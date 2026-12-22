using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using MobiliVendas.Core.Domain.Commands.Results;
using MobiliVendas.Core.Infra.DataContext;
using SQLite;

namespace Pegada.Core.Repositories
{
    // Acesso a dados da tela "Alteração de Grade" (EdicaoGradeItemCarrinho do PegadaIOS), exclusivo do Pegada.
    public class EdicaoGradeItemRepository
    {
        private readonly SQLiteAsyncConnection _sqlAsyncConnection;

        public EdicaoGradeItemRepository(ISqliteConnection context)
        {
            _sqlAsyncConnection = context.DbConnectionAsync();
        }

        private class CaixaAvulsaItem
        {
            public string CodItemProntaEntrega { get; set; }
            public string Agrupador { get; set; }
        }

        private class ConsumoAvulso
        {
            public string CodDerivacao { get; set; }
            public int Qtd { get; set; }
        }

        // Item do carrinho que veio do Estoque Avulso da PE (caixa com IndEstoqueAvulso, vendida por par).
        public async Task<bool> ItemEhAvulso(string codCarrinho, decimal codItemCarrinho)
        {
            return await _sqlAsyncConnection.ExecuteScalarAsync<int>(
                "SELECT COUNT(1) FROM TBT_ITEM_CARRINHO IC " +
                " INNER JOIN TBT_ITEM_PRONTA_ENTREGA IPE ON IPE.CodItemProntaEntrega = IC.CodItemProntaEntrega " +
                " WHERE IC.CodCarrinho = ? AND IC.CodItemCarrinho = ? AND IFNULL(IPE.IndEstoqueAvulso, 0) > 0",
                codCarrinho, (int)codItemCarrinho) > 0;
        }

        // Máximo por tamanho que o item avulso pode ter: pares da caixa (Agrupador "deriv|qtd|...") menos o que
        // OUTROS itens de carrinho de PE (tipo 7, situação 1/3/99) já usam da mesma caixa. Tamanho fora da caixa = 0.
        public async Task<Dictionary<string, int>> BuscarMaximoAvulso(string codCarrinho, decimal codItemCarrinho)
        {
            int codItem = (int)codItemCarrinho;
            var caixa = (await _sqlAsyncConnection.QueryAsync<CaixaAvulsaItem>(
                "SELECT IPE.CodItemProntaEntrega, IPE.Agrupador FROM TBT_ITEM_CARRINHO IC " +
                " INNER JOIN TBT_ITEM_PRONTA_ENTREGA IPE ON IPE.CodItemProntaEntrega = IC.CodItemProntaEntrega " +
                " WHERE IC.CodCarrinho = ? AND IC.CodItemCarrinho = ?",
                codCarrinho, codItem)).FirstOrDefault();

            var maximo = new Dictionary<string, int>();
            if (caixa == null)
                return maximo;

            var partes = (caixa.Agrupador ?? string.Empty).Split('|');
            for (int i = 0; i + 1 < partes.Length; i += 2)
            {
                decimal.TryParse(partes[i + 1], System.Globalization.NumberStyles.Any, System.Globalization.CultureInfo.InvariantCulture, out decimal qtd);
                maximo[partes[i]] = (maximo.TryGetValue(partes[i], out int atual) ? atual : 0) + (int)qtd;
            }

            var consumo = await _sqlAsyncConnection.QueryAsync<ConsumoAvulso>(
                "SELECT G.CodDerivacao, SUM(G.Qtd * IFNULL(NULLIF(IC.QtdCaixa, 0), 1)) AS Qtd " +
                "  FROM TBT_ITEM_CARRINHO IC " +
                " INNER JOIN TBT_CARRINHO C ON C.CodCarrinho = IC.CodCarrinho " +
                " INNER JOIN TBT_GRADE_ITEM_CARRINHO G ON G.CodCarrinho = IC.CodCarrinho AND G.CodItemCarrinho = IC.CodItemCarrinho " +
                " WHERE IC.CodItemProntaEntrega = ? " +
                "   AND C.CodTipoPedido = '7' AND C.CodSituacaoPedido IN ('1', '3', '99') " +
                "   AND NOT (IC.CodCarrinho = ? AND IC.CodItemCarrinho = ?) " +
                " GROUP BY G.CodDerivacao",
                caixa.CodItemProntaEntrega, codCarrinho, codItem);

            foreach (var c in consumo)
                if (maximo.ContainsKey(c.CodDerivacao))
                    maximo[c.CodDerivacao] = Math.Max(0, maximo[c.CodDerivacao] - c.Qtd);

            return maximo;
        }

        // Todas as numerações ativas da grade do item (com a quantidade atual do item; 0 quando ainda não há linha).
        // O carrinho do MV só guarda as numerações com quantidade, então sem isso não seria possível incluir um tamanho novo.
        public async Task<List<DerivacaoGradeResult>> BuscarDerivacoesEditaveis(string codCarrinho, decimal codItemCarrinho, string codGrade)
        {
            const string sql =
                "SELECT DG.CodDerivacao AS CodDerivacao, " +
                "       D.Descricao AS Descricao, " +
                "       IFNULL(GIC.Qtd, 0) AS Qtd, " +
                "       IFNULL(GIC.CodGradeItemCarrinho, 0) AS CodGradeItemCarrinho, " +
                "       IFNULL(DG.Ordem, 0) AS Ordem " +
                "FROM TBT_DERIVACAO_GRADE DG " +
                "INNER JOIN TBT_DERIVACAO D ON D.CodDerivacao = DG.CodDerivacao " +
                "LEFT JOIN TBT_GRADE_ITEM_CARRINHO GIC ON GIC.CodCarrinho = ? AND GIC.CodItemCarrinho = ? AND GIC.CodDerivacao = DG.CodDerivacao " +
                "WHERE DG.CodGrade = ? " +
                "AND (DG.IndAtivo = 1 OR GIC.CodGradeItemCarrinho IS NOT NULL) " +
                // Pela numeração (37, 38, ... 44); descrição não numérica vai antes, em ordem alfabética, e empate cai no Ordem.
                "ORDER BY CASE WHEN D.Descricao GLOB '[0-9]*' THEN 1 ELSE 0 END, CAST(D.Descricao AS REAL), D.Descricao, DG.Ordem";

            return await _sqlAsyncConnection.QueryAsync<DerivacaoGradeResult>(sql, codCarrinho, (int)codItemCarrinho, codGrade);
        }

        private class TamanhoPais
        {
            public string CodDerivacao { get; set; }
            public string Descricao { get; set; }
        }

        // Mesma regra da grade BR/EX do carrinho (CarrinhoRepository.BuscarTamanhosPaisCliente / loadGradeForItem do PegadaIOS):
        // cliente de outro país vê o tamanho do país (DERIVACAO_PAIS, ou o BR se não houver); país sem nenhuma derivação
        // cadastrada usa a grade BR. Cliente BR: null.
        public async Task<Dictionary<string, string>> BuscarTamanhosPais(string codPessoaCliente, IEnumerable<string> codDerivacoes)
        {
            string codPais = await _sqlAsyncConnection.ExecuteScalarAsync<string>(
                "SELECT CodPais FROM TBT_CLIENTE WHERE CodPessoaCliente = ?", codPessoaCliente);
            if (string.IsNullOrEmpty(codPais) || codPais == "1")
                return null;

            int derivacoes = await _sqlAsyncConnection.ExecuteScalarAsync<int>(
                "SELECT COUNT(*) FROM TBT_DERIVACAO_PAIS WHERE CodPais = ?", codPais);
            if (derivacoes == 0)
                return null;

            var codigos = codDerivacoes.Where(c => !string.IsNullOrEmpty(c)).Distinct().ToList();
            if (codigos.Count == 0)
                return null;

            var tamanhos = await _sqlAsyncConnection.QueryAsync<TamanhoPais>(
                "SELECT D.CodDerivacao AS CodDerivacao, " +
                "       CASE WHEN DP.DescricaoDerivacao IS NULL THEN D.Descricao ELSE DP.DescricaoDerivacao END AS Descricao " +
                "  FROM TBT_DERIVACAO D " +
                "  LEFT JOIN TBT_DERIVACAO_PAIS DP ON DP.CodDerivacao = D.CodDerivacao AND DP.CodPais = ? " +
                " WHERE D.CodDerivacao IN (" + string.Join(",", codigos.Select(_ => "?")) + ")",
                new object[] { codPais }.Concat(codigos).ToArray());

            return tamanhos.GroupBy(t => t.CodDerivacao).ToDictionary(g => g.Key, g => g.First().Descricao);
        }

        // ProdutoAtendimento tamanhoForModelo: (iOS) — tamanhos de corrugado do modelo, ex.: "6|9|10|12|15".
        public async Task<string> BuscarTamanhosPossiveis(string codProduto)
        {
            return await _sqlAsyncConnection.ExecuteScalarAsync<string>(
                "SELECT M.TamanhosPossiveis FROM TBT_PRODUTO P " +
                "INNER JOIN TBT_MODELO M ON M.CodModelo = P.CodModelo " +
                "WHERE P.CodProduto = ? LIMIT 1", codProduto);
        }

        // Parâmetro 6 do tipo de pedido: 'S' = o pedido é encaixotado em corrugados.
        public async Task<bool> TipoPedidoExigeCorrugado(string codTipoPedido)
        {
            var valor = await _sqlAsyncConnection.ExecuteScalarAsync<string>(
                "SELECT Valor FROM TBT_PARAMETRO_TIPO_PEDIDO WHERE CodParametro = 6 AND CodTipoPedido = ?", codTipoPedido);
            return string.Equals(valor, "S", StringComparison.OrdinalIgnoreCase);
        }

        // +editarGradeFromItemCarrinho: + -atualizaCarrinho (iOS): grava a grade do item, zera "sem grade", recalcula os totais.
        // qtdCaixa: só no encaixotamento (1ª caixa grava a quantidade de caixas da linha); null mantém a do item.
        public async Task SalvarGrade(string codCarrinho, decimal codItemCarrinho, IList<KeyValuePair<string, int>> quantidades, int? qtdCaixa = null)
        {
            int codItem = (int)codItemCarrinho;
            int total = quantidades.Sum(q => q.Value);

            await _sqlAsyncConnection.RunInTransactionAsync(conn =>
            {
                foreach (var q in quantidades)
                {
                    int alteradas = conn.Execute(
                        "UPDATE TBT_GRADE_ITEM_CARRINHO SET Qtd = ?, CtrlDataOperacao = ? " +
                        "WHERE CodCarrinho = ? AND CodItemCarrinho = ? AND CodDerivacao = ?",
                        q.Value, DateTime.Now, codCarrinho, codItem, q.Key);

                    if (alteradas == 0 && q.Value > 0)
                    {
                        int codGradeItem = conn.ExecuteScalar<int>(
                            "SELECT IFNULL(MAX(CodGradeItemCarrinho), 0) + 1 FROM TBT_GRADE_ITEM_CARRINHO WHERE CodCarrinho = ? AND CodItemCarrinho = ?",
                            codCarrinho, codItem);

                        conn.Execute(
                            "INSERT INTO TBT_GRADE_ITEM_CARRINHO (CodCarrinho, CodItemCarrinho, CodGradeItemCarrinho, CodDerivacao, Qtd, QtdNaGrade, CtrlDataOperacao) " +
                            "VALUES (?, ?, ?, ?, ?, 0, ?)",
                            codCarrinho, codItem, codGradeItem, q.Key, q.Value, DateTime.Now);
                    }
                }

                // O carrinho do MV não guarda numeração sem quantidade.
                conn.Execute(
                    "DELETE FROM TBT_GRADE_ITEM_CARRINHO WHERE CodCarrinho = ? AND CodItemCarrinho = ? AND Qtd = 0",
                    codCarrinho, codItem);

                conn.Execute(
                    "UPDATE TBT_ITEM_CARRINHO SET QtdTotal = ?, ItemSemGrade = 0 WHERE CodCarrinho = ? AND CodItemCarrinho = ?",
                    total, codCarrinho, codItem);

                if (qtdCaixa.HasValue)
                    conn.Execute(
                        "UPDATE TBT_ITEM_CARRINHO SET QtdCaixa = ? WHERE CodCarrinho = ? AND CodItemCarrinho = ?",
                        qtdCaixa.Value, codCarrinho, codItem);
            });
        }

        private class ColunaTabela
        {
            public string name { get; set; }
        }

        // Encaixotamento na edição (EncaixotamentoViewController -salvaPedido, PegadaIOS): cada caixa além da 1ª vira um item
        // novo no mesmo carrinho (addProdutoDesmembradoToCarrinho). Aqui o item novo é uma cópia do item editado (mesmo preço,
        // descontos e loja) com a grade e a quantidade de caixas da linha. Retorna o CodItemCarrinho criado.
        public async Task<int> IncluirItemCaixa(string codCarrinho, decimal codItemOrigem, IList<KeyValuePair<string, int>> quantidades, int qtdCaixa)
        {
            int codOrigem = (int)codItemOrigem;
            int total = quantidades.Sum(q => q.Value);

            var colunasItem = (await _sqlAsyncConnection.QueryAsync<ColunaTabela>("PRAGMA table_info(TBT_ITEM_CARRINHO);"))
                .Select(c => c.name).ToList();
            var colunasDesc = (await _sqlAsyncConnection.QueryAsync<ColunaTabela>("PRAGMA table_info(TBT_ITEM_CARRINHO_DESC);"))
                .Select(c => c.name).ToList();

            int codNovo = 0;

            await _sqlAsyncConnection.RunInTransactionAsync(conn =>
            {
                codNovo = conn.ExecuteScalar<int>(
                    "SELECT IFNULL(MAX(CodItemCarrinho), 0) + 1 FROM TBT_ITEM_CARRINHO WHERE CodCarrinho = ?", codCarrinho);

                string Valor(string coluna)
                {
                    if (string.Equals(coluna, "CodItemCarrinho", StringComparison.OrdinalIgnoreCase)) return codNovo.ToString();
                    if (string.Equals(coluna, "QtdCaixa", StringComparison.OrdinalIgnoreCase)) return qtdCaixa.ToString();
                    if (string.Equals(coluna, "QtdTotal", StringComparison.OrdinalIgnoreCase)) return total.ToString();
                    if (string.Equals(coluna, "ItemSemGrade", StringComparison.OrdinalIgnoreCase)) return "0";
                    return "[" + coluna + "]";
                }

                conn.Execute(
                    "INSERT INTO TBT_ITEM_CARRINHO (" + string.Join(",", colunasItem.Select(c => "[" + c + "]")) + ") " +
                    "SELECT " + string.Join(",", colunasItem.Select(Valor)) + " FROM TBT_ITEM_CARRINHO " +
                    "WHERE CodCarrinho = ? AND CodItemCarrinho = ?",
                    codCarrinho, codOrigem);

                if (colunasDesc.Count > 0)
                {
                    conn.Execute(
                        "INSERT INTO TBT_ITEM_CARRINHO_DESC (" + string.Join(",", colunasDesc.Select(c => "[" + c + "]")) + ") " +
                        "SELECT " + string.Join(",", colunasDesc.Select(c =>
                            string.Equals(c, "SeqItemPedido", StringComparison.OrdinalIgnoreCase) ? codNovo.ToString() : "[" + c + "]")) +
                        " FROM TBT_ITEM_CARRINHO_DESC WHERE CodCarrinho = ? AND SeqItemPedido = ?",
                        codCarrinho, codOrigem);
                }

                int codGradeItem = 1;
                foreach (var q in quantidades.Where(q => q.Value > 0))
                {
                    conn.Execute(
                        "INSERT INTO TBT_GRADE_ITEM_CARRINHO (CodCarrinho, CodItemCarrinho, CodGradeItemCarrinho, CodDerivacao, Qtd, QtdNaGrade, CtrlDataOperacao) " +
                        "VALUES (?, ?, ?, ?, ?, 0, ?)",
                        codCarrinho, codNovo, codGradeItem++, q.Key, q.Value, DateTime.Now);
                }
            });

            return codNovo;
        }

        // Modelo do produto (o encaixotamento busca os tamanhos de corrugado pelo CodModelo da grade).
        public async Task<string> BuscarCodModelo(string codProduto)
        {
            return await _sqlAsyncConnection.ExecuteScalarAsync<string>(
                "SELECT CodModelo FROM TBT_PRODUTO WHERE CodProduto = ? LIMIT 1", codProduto);
        }

        // -atualizaCarrinho (iOS): só quantidade e valores do cabeçalho; não mexe em preço líquido nem em descontos dos itens.
        public async Task AtualizarTotaisCarrinho(string codCarrinho)
        {
            await _sqlAsyncConnection.RunInTransactionAsync(conn =>
            {
                conn.Execute(
                    "UPDATE TBT_CARRINHO SET " +
                    " QtdTotal = (SELECT SUM(IC.QtdCaixa * IC.QtdTotal) FROM TBT_ITEM_CARRINHO IC WHERE IC.CodCarrinho = ? AND IC.StatusFilho IS NULL), " +
                    " ValorTotal = (SELECT SUM((IC.QtdCaixa * IC.QtdTotal) * IC.ValorUnitario) FROM TBT_ITEM_CARRINHO IC WHERE IC.CodCarrinho = ? AND IC.StatusFilho IS NULL), " +
                    " ValorTotalLiquido = (SELECT SUM((IC.QtdCaixa * IC.QtdTotal) * IC.ValorUnitarioLiquido) FROM TBT_ITEM_CARRINHO IC WHERE IC.CodCarrinho = ? AND IC.StatusFilho IS NULL) " +
                    "WHERE CodCarrinho = ?",
                    codCarrinho, codCarrinho, codCarrinho, codCarrinho);
            });
        }
    }
}
