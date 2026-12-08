using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Diagnostics;
using System.Linq;
using System.Threading.Tasks;
using Pegada.Core.Entities;
using MobiliVendas.Core.Domain.Commands.Inputs;
using MobiliVendas.Core.Domain.Commands.Results;
using MobiliVendas.Core.Domain.Entities;
using MobiliVendas.Core.Domain.Repositories;
using MobiliVendas.Core.Infra.DataContext;
using SQLite;
using System.Runtime.ConstrainedExecution;
using Syncfusion.SfDataGrid.XForms;
using static Dropbox.Api.Files.WriteMode;

namespace Pegada.Core.Repositories
{
    public class CarrinhoRepository : MobiliVendas.Core.Infra.Repositories.CarrinhoRepository
    {
        public CarrinhoRepository(ISqliteConnection context, INivelRepository nivelRepository, ITabelaPrecoRepository tabelaPrecoRepository) : base(context, nivelRepository, tabelaPrecoRepository)
        {
        }

        public override Task<List<CarrinhoCommandResult>> GetCarrinhos(BuscarCarrinhoCommand command)
            => GetCarrinhos(command, true);

        // Badge e pré-leitura da tela usam o PRO_CARRINHO_GET do Pegada, o mesmo da lista. O do shared não tem a regra dos
        // carrinhos criticados (99): com ele o badge divergia e a tela podia ficar vazia.
        public override async Task<int> ContarCarrinhos(BuscarCarrinhoCommand command)
        {
            return (await BuscarCodigosCarrinhos(command)).Count;
        }

        public override async Task<List<string>> BuscarCodigosCarrinhos(BuscarCarrinhoCommand command)
        {
            // PRO_CARRINHO_GET termina em ';' - sem tirar não dá para usar como subconsulta.
            string sql = ManagerQuery.MakeSql("PRO_CARRINHO_GET", "Query", command).Trim().TrimEnd(';');
            var carrinhos = await _sqlAsyncConnection.QueryAsync<CarrinhoCommandResult>($"SELECT CodCarrinho FROM (\n{sql}\n)");
            return carrinhos.Select(c => c.CodCarrinho).ToList();
        }

        // Tela do Carrinho: itens sem a foto (base64 de cada item, ~75-170 KB). A tela só mostra a do item selecionado,
        // buscada depois por PreencherFotosItens; impressão/PDF continuam usando GetCarrinhos com foto.
        public Task<List<CarrinhoCommandResult>> GetCarrinhosSemFoto(BuscarCarrinhoCommand command)
            => GetCarrinhos(command, false);

        // Mesma subconsulta do PRO_ITEM_CARRINHO_GET, só para os itens ainda sem foto (cada produto uma vez).
        public async Task PreencherFotosItens(IEnumerable<ItemCommandResult> itens)
        {
            if (itens == null)
                return;
            var porProduto = itens.Where(i => i != null && i.Imagem == null && !string.IsNullOrEmpty(i.CodProduto))
                                  .GroupBy(i => i.CodProduto).ToList();
            foreach (var grupo in porProduto)
            {
                string imagem = await _sqlAsyncConnection.ExecuteScalarAsync<string>(
                    "SELECT FP.Imagem FROM TBT_FOTO_PRODUTO FP " +
                    "INNER JOIN TBT_PRODUTO P ON FP.CodProdutoFoto = P.CodProdutoFoto AND P.CodProduto = ? LIMIT 1", grupo.Key);
                if (imagem == null)
                    continue;
                foreach (var item in grupo)
                    item.Imagem = imagem;
            }
        }

        private static readonly System.Text.RegularExpressions.Regex SubconsultaFotoItem = new System.Text.RegularExpressions.Regex(
            @"\(\s*SELECT\s+FP\.Imagem\s+FROM\s+TBT_FOTO_PRODUTO\s+FP\b.*?LIMIT\s+1\s*\)\s*AS\s+Imagem\b",
            System.Text.RegularExpressions.RegexOptions.Singleline | System.Text.RegularExpressions.RegexOptions.IgnoreCase);

        private async Task<List<CarrinhoCommandResult>> GetCarrinhos(BuscarCarrinhoCommand command, bool comFoto)
        {
            //command.CodPessoaCliente = command.CodPessoaCliente.Replace(".", "").Replace("/", "").Replace("-", "");
            //string sql = ManagerQuery.MakeSql("PRO_CARRINHO_GET", "Query", command);
            //var carrinhos = await _sqlAsyncConnection.QueryAsync<CarrinhoCommandResult>(sql);

            //if (carrinhos?.Count > 0)
            //{
            //    foreach (var car in carrinhos)
            //    {
            //        //tratamento para ajustar erro onde o carrinho fica sem o tipo de deposito.
            //        if (string.IsNullOrEmpty(car.CodDeposito)) {
            //            string codDeposito = await BuscarDepositoCarrinho(car.CodCarrinho);
            //            await AtualizaDepositoCarrinho(car.CodCarrinho, codDeposito);
            //        }
            //    }
            //}

            string sqlAtualizado = ManagerQuery.MakeSql("PRO_CARRINHO_GET", "Query", command);
            var carrinhosAtualizado = await _sqlAsyncConnection.QueryAsync<CarrinhoCommandResult>(sqlAtualizado);
            if (carrinhosAtualizado?.Count > 0)
            {
                foreach (var car in carrinhosAtualizado)
                {
                    car.Itens = await BuscarItensCarrinho(new BuscarItensCarrinhoCommand(car.CodCarrinho, car.CodTabelaPreco), comFoto);
                    var tamanhosPais = await BuscarTamanhosPaisCliente(car.CodCarrinho, car.CodPessoaCliente);

                    foreach (var item in car.Itens)
                    {
                        var grades = await BuscarGradesDoItem(new BuscarGradesItemCommand(car.CodCarrinho, item.CodItemCarrinho));
                        if (car.IndEmAlocacao == 1) {

                            grades = await BuscarGradesDoItemAlocado(new BuscarGradesItemCommand(car.CodCarrinho, item.CodItemCarrinho));

                            foreach (var grade in grades)
                            {
                                item.Grades.Add(grade);
                            }
                        }
                        else {
                            foreach (var grade in grades)
                            {
                                item.Grades.Add(grade);
                            }
                        }

                        // Cliente estrangeiro: tamanho do país em Descricao e o BR em DescricaoOriginal (grade BR/EX da tela)
                        if (tamanhosPais != null)
                        {
                            foreach (var grade in item.Grades)
                            {
                                if (tamanhosPais.TryGetValue($"{(int)grade.CodItemCarrinho}|{(int)grade.CodGradeItemCarrinho}", out var tamanho))
                                {
                                    grade.Descricao = tamanho.Descricao;
                                    grade.DescricaoOriginal = tamanho.DescricaoOriginal;
                                }
                            }
                        }
                    }
                }
            }

            return carrinhosAtualizado;
        }

        private class TamanhoPaisGrade
        {
            public string Chave { get; set; }
            public string Descricao { get; set; }
            public string DescricaoOriginal { get; set; }
        }

        // loadGradeForItem / gradesForItemCarrinho:andClientePais: (ItemCarrinhoTableViewController e GradeItemCarrinho.m,
        // PegadaIOS): cliente de outro país vê o tamanho do país (DERIVACAO_PAIS, ou o BR se não houver) e o BR original.
        // País sem nenhuma derivação cadastrada usa a grade BR (Defeito #21271). Cliente BR: null (grade como antes).
        private async Task<Dictionary<string, TamanhoPaisGrade>> BuscarTamanhosPaisCliente(string codCarrinho, string codPessoaCliente)
        {
            string codPais = await _sqlAsyncConnection.ExecuteScalarAsync<string>(
                "SELECT CodPais FROM TBT_CLIENTE WHERE CodPessoaCliente = ?", codPessoaCliente);
            if (string.IsNullOrEmpty(codPais) || codPais == "1")
                return null;

            int derivacoes = await _sqlAsyncConnection.ExecuteScalarAsync<int>(
                "SELECT COUNT(*) FROM TBT_DERIVACAO_PAIS WHERE CodPais = ?", codPais);
            if (derivacoes == 0)
                return null;

            var tamanhos = await _sqlAsyncConnection.QueryAsync<TamanhoPaisGrade>(
                "SELECT CAST(CAST(G.CodItemCarrinho AS INTEGER) AS TEXT) || '|' || CAST(CAST(G.CodGradeItemCarrinho AS INTEGER) AS TEXT) AS Chave, " +
                "       CASE WHEN DP.DescricaoDerivacao IS NULL THEN D.Descricao ELSE DP.DescricaoDerivacao END AS Descricao, " +
                "       D.Descricao AS DescricaoOriginal " +
                "  FROM TBT_GRADE_ITEM_CARRINHO G " +
                "  LEFT JOIN TBT_DERIVACAO D ON D.CodDerivacao = G.CodDerivacao " +
                "  LEFT JOIN TBT_DERIVACAO_PAIS DP ON DP.CodDerivacao = D.CodDerivacao AND DP.CodPais = ? " +
                " WHERE G.CodCarrinho = ? ", codPais, codCarrinho);

            var mapa = new Dictionary<string, TamanhoPaisGrade>();
            foreach (var t in tamanhos)
                mapa[t.Chave] = t;
            return mapa;
        }

        public virtual async Task<List<CarrinhoPreVenda>> GetCarrinhosPreVenda(BuscarCarrinhoCommand command)
        {
            string sql = ManagerQuery.MakeSql("PRO_CARRINHO_PRE_VENDA", "Query", command);
            var carrinhos = await _sqlAsyncConnection.QueryAsync<CarrinhoPreVenda>(sql);

            return carrinhos;
        }

        public async Task AtualizaDesconto(decimal desconto, string codCarrinho, decimal codItem)
        {
            string update = ManagerQuery.MakeSql("CARRINHO_UPDATE_DESCONTO_ITEM", "Function", new { Desconto = desconto, CodCarrinho = codCarrinho, CodItemCarrinho = codItem });
            await _sqlAsyncConnection.ExecuteAsync(update);
        }

        // Mesmo CARRINHO_UPDATE_QTD do AtualizaQtdCarrinho, para todos os carrinhos numa transação só. No atendimento de
        // rede são dezenas de carrinhos com vários UPDATEs cada, e cada comando solto era uma gravação em disco.
        public async Task AtualizaQtdCarrinhos(List<string> codigosCarrinhos)
        {
            var comandos = codigosCarrinhos
                .SelectMany(cod => ManagerQuery.MakeSql("CARRINHO_UPDATE_QTD", "Function", new { CodCarrinho = cod })
                    .Split(new[] { ';' }, StringSplitOptions.RemoveEmptyEntries))
                .Where(comando => !string.IsNullOrWhiteSpace(comando))
                .ToList();

            try
            {
                await _sqlAsyncConnection.RunInTransactionAsync(conexao =>
                {
                    foreach (var comando in comandos)
                        conexao.Execute(comando);
                });
            }
            catch (Exception ex)
            {
                // A transação foi desfeita: segue carrinho a carrinho, para um com problema não travar os outros.
                Debug.WriteLine($"CarrinhoRepository => AtualizaQtdCarrinhos {ex.Message}");
                foreach (var cod in codigosCarrinhos)
                    await AtualizaQtdCarrinho(cod);
            }
        }

        public override async Task<bool> AtualizaQtdCarrinho(string codCarrinho)
        {
            int rowsAffected = 0;
            try
            {
                string sql = ManagerQuery.MakeSql("CARRINHO_UPDATE_QTD", "Function", new { CodCarrinho = codCarrinho });
                var statements = sql.Split(new[] { ';' }, StringSplitOptions.RemoveEmptyEntries);
                foreach (var statement in statements)
                {
                    if (string.IsNullOrWhiteSpace(statement))
                        continue;

                    // Soma de todos os comandos: o último (CodFabrica IS NULL) costuma não alterar nada quando os
                    // itens já têm fábrica, e olhar só ele fazia o Salvar do fechamento acusar erro ao persistir.
                    rowsAffected += await _sqlAsyncConnection.ExecuteAsync(statement);
                }
            }
            catch (SQLiteException sqliteException)
            {
                if (sqliteException.Result == SQLite3.Result.Busy)
                {
                    await AtualizaQtdCarrinho(codCarrinho);
                }

                throw;
            }
            catch (Exception ex)
            {
                Debug.Write("CarrinhoRepository => Atualizar QTD Carrinho");
                Debug.Write(ex.Message);
            }


            return rowsAffected > 0;
        }

        /// <summary>
        /// Item de Estoque Futuro envia a data de disponibilidade em CUSTOM3 (dd/MM/yyyy), igual ao
        /// jsonDataForCarrinho do WebservicePedidoHelper (PegadaIOS). Item 'DISPONIVEL' não envia.
        /// </summary>
        private static string DataDisponibilidadeTransmissao(string dataDisponibilidade)
        {
            if (string.IsNullOrEmpty(dataDisponibilidade) || dataDisponibilidade == "DISPONIVEL")
                return null;

            if (DateTime.TryParse(dataDisponibilidade, System.Globalization.CultureInfo.InvariantCulture, System.Globalization.DateTimeStyles.None, out DateTime data))
                return data.ToString("dd/MM/yyyy", System.Globalization.CultureInfo.InvariantCulture);

            return null;
        }

        // +itensDescForCarrinho: (ItemCarrinho.m, PegadaIOS): descontos dos itens enviados no putEnviaDescontos.
        public Task<List<TBT_ITEM_CARRINHO_DESC>> BuscarItensDescParaEnvio(string codCarrinho)
        {
            return _sqlAsyncConnection.QueryAsync<TBT_ITEM_CARRINHO_DESC>(
                "SELECT SeqItemPedido, CodCarrinho, CodDesconto, Acumulador, PercentualDesconto " +
                "  FROM TBT_ITEM_CARRINHO_DESC " +
                " WHERE CodCarrinho = ? " +
                "   AND SeqItemPedido NOT LIKE '%.%' " +
                "   AND EXISTS (SELECT * FROM TBT_ITEM_CARRINHO IC " +
                "                WHERE IC.CodCarrinho = TBT_ITEM_CARRINHO_DESC.CodCarrinho " +
                "                  AND IC.CodItemCarrinho = TBT_ITEM_CARRINHO_DESC.SeqItemPedido)",
                codCarrinho);
        }

        public override async Task<WcfPedidoModelInput> BuscarCarrinhoParaTransmissao(string codCarrinho)
        {
            var camposCarrinho = (await _sqlAsyncConnection.QueryAsync<SqliteTableInfoCommandResult>(
                "PRAGMA table_info(TBT_CARRINHO);"))
                .Select(x => x.name)
                .ToList();

            string sqlCamposCarrinho = string.Join(",", camposCarrinho);

            var carrinho = (await _sqlAsyncConnection.QueryAsync<Integracao_TBT_CARRINHO>(
                $"SELECT {sqlCamposCarrinho} FROM TBT_CARRINHO WHERE CodCarrinho = '{codCarrinho}';"))
                .FirstOrDefault();

            // jsonDataForCarrinho (PegadaIOS): carrinho cancelado (7) vai com 7, é o cancelamento no servidor; senão vai com 3.
            // Tarefa #28357 (transmitirCarrinhosChecados): cliente novo (código com ".") vai com 97, aguardando o cadastro.
            if (carrinho.CodSituacaoPedido != "7")
                carrinho.CodSituacaoPedido = (carrinho.CodPessoaCliente ?? "").Contains(".") ? "97" : "3";

            var camposItem = (await _sqlAsyncConnection.QueryAsync<SqliteTableInfoCommandResult>(
                "PRAGMA table_info(TBT_ITEM_CARRINHO);"))
                .Select(x => x.name)
                .ToList();

            string sqlCamposItem = string.Join(",", camposItem);

            var itens = await _sqlAsyncConnection.QueryAsync<TBT_ITEM_CARRINHO>(
                $"SELECT {sqlCamposItem} FROM TBT_ITEM_CARRINHO WHERE CodCarrinho = '{codCarrinho}';");

            var camposItemDesc = (await _sqlAsyncConnection
                                .QueryAsync<SqliteTableInfoCommandResult>(
                                    "PRAGMA table_info(TBT_ITEM_CARRINHO_DESC);"))
                                .Select(x => x.name)
                                .ToList();

            string sqlCamposItemDesc = string.Join(",", camposItemDesc);

            var itensDesc = await _sqlAsyncConnection.QueryAsync<TBT_ITEM_CARRINHO_DESC>(
                $"SELECT {sqlCamposItemDesc} FROM TBT_ITEM_CARRINHO_DESC WHERE CodCarrinho = '{codCarrinho}';");

            var grades = await _sqlAsyncConnection
                .Table<TBT_GRADE_ITEM_CARRINHO>()
                .Where(x => x.CodCarrinho == codCarrinho)
                .ToListAsync();

            foreach (var item in itens)
            {
                item.Grades = grades
                    .Where(x =>
                        x.CodCarrinho == item.CodCarrinho &&
                        x.CodItemCarrinho == item.CodItemCarrinho)
                    .ToList();
            }

            var pedido = new PEDIDOVENDA
            {
                CODCARRINHO = carrinho.CodCarrinho,
                CODMARCA = carrinho.CodMarca,
                CODTABELAPRECO = carrinho.CodTabelaPreco,
                CODTIPOPEDIDO = carrinho.CodTipoPedido,
                CODSITUACAOPEDIDO = carrinho.CodSituacaoPedido,

                CODPESSOAREPRESENTANTE = carrinho.CodPessoaRepresentante,
                CODPESSOAPREPOSTO = carrinho.CodPessoaPreposto,
                CODPESSOACLIENTE = carrinho.CodPessoaCliente,

                CODUSUARIO = carrinho.CodUsuario.ToString(),

                NUMEROPEDIDOCLIENTE = carrinho.OrdemCompra,

                CODPEDIDO = carrinho.CodCarrinho,

                CODATENDIMENTO = carrinho.CodAtendimento,

                DATAEMISSAO = carrinho.DataEmissao?.ToString("yyyy-MM-dd"),
                DATAENTREGA = carrinho.DataEntrega?.ToString("yyyy-MM-dd"),

                VALORTOTAL = carrinho.ValorTotal,
                VALORTOTALLIQUIDO = carrinho.ValorTotalLiquido,

                EMAILNOTIFICACAO = carrinho.Email,

                OBSERVACAO = carrinho.Observacoes,

                QTDTOTAL = carrinho.QtdTotal,

                CUSTOM1 = carrinho.CodSemana,
                CUSTOM2 = carrinho.CodFabrica,
                CUSTOM4 = carrinho.CodTransportadora,
                CUSTOM12 = carrinho.CodAgrupamentoLinha,
                CUSTOM20 = "IPAD",

                CODINSTALACAO = carrinho.CodInstalacao,

                CODCONDICAOESPECIAL = carrinho.CodCondicaoEspecial,
                CODPAISGRADE = carrinho.CodPaisGrade,
                CODCONDICAOPAGAMENTO = carrinho.CodCondicaoPagamento,

                INDPRECOLIQUIDO = carrinho.IndPrecoLiquido,

                ITENS_DESC = itensDesc.Select(d => new ITEMDESCONTO
                {
                    CODCARRINHO = d.CodCarrinho,
                    SEQITEMPEDIDO = d.SeqItemPedido,
                    CODDESCONTO = d.CodDesconto,
                    ACUMULADOR = d.Acumulador.ToString(),
                    PERCENTUALDESCONTO = d.PercentualDesconto
                }).ToList(),

                ITENS = itens.Select(x => new ITEMPEDIDO
                {
                    CODCARRINHO = x.CodCarrinho,
                    SEQITEMPEDIDO = x.CodItemCarrinho,
                    CODPRODUTO = x.CodProduto,
                    CODGRADE = x.CodGrade,
                    QTDCAIXA = x.QtdCaixa,
                    QTDTOTAL = x.QtdTotal,
                    VALORUNITARIO = x.ValorUnitario,
                    VALORUNITARIOLIQUIDO = x.ValorUnitarioLiquido,
                    PERCENTUALDESCONTO = x.PercDesc,
                    PERCENTUALDESCONTO1 = x.PercDesc1,
                    PERCENTUALDESCONTO2 = x.PercDesc2,
                    PERCENTUALDESCONTO3 = x.PercDesc3,
                    PERCENTUALDESCONTO4 = x.PercDesc4,
                    PERCENTUALDESCONTO5 = x.PercDesc5,

                    CUSTOM1 = x.QtdTotal?.ToString(),
                    CUSTOM2 = x.NomeLoja,
                    CUSTOM3 = DataDisponibilidadeTransmissao(x.DataDisponibilidade),
                    CUSTOM4 = x.Estabelecimento,
                    CUSTOM5 = x.Localizacao,
                    MARKUP = x.Markup,
                    VALORUNITARIOLIQUIDODIF = x.ValorUnitarioLiquidoDif,
                    VALORUNITARIOLIQUIDOORIGINAL = x.ValorUnitarioLiquidoOriginal,
                    CODITEMPRONTAENTREGA = x.CodItemProntaEntrega,
                    CODINSTALACAO = carrinho.CodInstalacao,

                    GRADES = x.Grades?.Select(g => new GRADEPEDIDO
                    {
                        CODCARRINHO = g.CodCarrinho,
                        SEQITEMPEDIDO = g.CodItemCarrinho,
                        SEQGRADEITEMPEDIDO = g.CodGradeItemCarrinho,
                        CODDERIVACAO = g.CodDerivacao,
                        QTD = g.Qtd,
                        CODINSTALACAO = carrinho.CodInstalacao
                    }).ToList()
                }).ToList()
            };

            return new WcfPedidoModelInput
            {
                PEDIDOVENDA = pedido
            };
        }

        //public override async Task<WcfPedidoModelInput> BuscarCarrinhoParaTransmissao(string codCarrinho)
        //{
        //    var camposCarrinho = (await _sqlAsyncConnection.QueryAsync<SqliteTableInfoCommandResult>("PRAGMA table_info(TBT_CARRINHO);")).Select(x => x.name).ToList();
        //    string sqlCamposCarrinho = string.Join(",", camposCarrinho);
        //    var carrinho = (await _sqlAsyncConnection.QueryAsync<Integracao_TBT_CARRINHO>($"SELECT {sqlCamposCarrinho} FROM TBT_CARRINHO WHERE CodCarrinho = '{codCarrinho}';")).FirstOrDefault();
        //    carrinho.CodSituacaoPedido = "3";

        //    var camposItem = (await _sqlAsyncConnection.QueryAsync<SqliteTableInfoCommandResult>("PRAGMA table_info(TBT_ITEM_CARRINHO);")).Select(x => x.name).ToList();
        //    string sqlCamposItem = string.Join(",", camposItem);
        //    sqlCamposItem = sqlCamposItem.Substring(0, sqlCamposItem.Length);
        //    var itens = await _sqlAsyncConnection.QueryAsync<TBT_ITEM_CARRINHO>($"SELECT {sqlCamposItem} FROM TBT_ITEM_CARRINHO WHERE CodCarrinho = '{codCarrinho}';");
        //    var grades = await _sqlAsyncConnection.Table<TBT_GRADE_ITEM_CARRINHO>().Where(x => x.CodCarrinho == codCarrinho).ToListAsync();

        //    WcfPedidoModelInput retorno = new WcfPedidoModelInput();
        //    foreach (var item in itens)
        //    {
        //        item.Grades = new List<TBT_GRADE_ITEM_CARRINHO>();
        //        var lstGrades = grades.Where(x => x.CodCarrinho == item.CodCarrinho && x.CodItemCarrinho == item.CodItemCarrinho).ToList();
        //        if (lstGrades != null)
        //        {
        //            item.Grades.AddRange(lstGrades);
        //        }
        //    }

        //    PEDIDOVENDA pedido = new PEDIDOVENDA();
        //    pedido.Carrinho = carrinho;
        //    pedido.Itens = itens;

        //    retorno.PEDIDOVENDA = pedido;
        //    return retorno;
        //}

        public override async Task<WcfPedidoModelInput> BuscarCarrinhoParaTransmissaoCancelado(string codCarrinho, string user, string motivoCancelamento = null)
        {
            //var camposCarrinho = (await _sqlAsyncConnection.QueryAsync<SqliteTableInfoCommandResult>("PRAGMA table_info(TBT_CARRINHO);")).Select(x => x.name).ToList();
            //string sqlCamposCarrinho = string.Join(",", camposCarrinho);
            //var carrinho = (await _sqlAsyncConnection.QueryAsync<Integracao_TBT_CARRINHO>($"SELECT {sqlCamposCarrinho} FROM TBT_CARRINHO WHERE CodCarrinho = '{codCarrinho}';")).FirstOrDefault();
            //carrinho.CodSituacaoPedido = "3";
            ////Tarefa 30914
            //carrinho.UserCancel = user;
            //carrinho.MotivoCancelamento = motivoCancelamento;

            //var camposItem = (await _sqlAsyncConnection.QueryAsync<SqliteTableInfoCommandResult>("PRAGMA table_info(TBT_ITEM_CARRINHO);")).Select(x => x.name).ToList();
            //string sqlCamposItem = string.Join(",", camposItem);
            //sqlCamposItem = sqlCamposItem.Substring(0, sqlCamposItem.Length);
            //var itens = await _sqlAsyncConnection.QueryAsync<TBT_ITEM_CARRINHO>($"SELECT {sqlCamposItem} FROM TBT_ITEM_CARRINHO WHERE CodCarrinho = '{codCarrinho}';");
            //var grades = await _sqlAsyncConnection.Table<TBT_GRADE_ITEM_CARRINHO>().Where(x => x.CodCarrinho == codCarrinho).ToListAsync();

            WcfPedidoModelInput retorno = new WcfPedidoModelInput();
            //foreach (var item in itens)
            //{
            //    item.Grades = new List<TBT_GRADE_ITEM_CARRINHO>();
            //    var lstGrades = grades.Where(x => x.CodCarrinho == item.CodCarrinho && x.CodItemCarrinho == item.CodItemCarrinho).ToList();
            //    if (lstGrades != null)
            //    {
            //        item.Grades.AddRange(lstGrades);
            //    }
            //}

            //PEDIDOVENDA pedido = new PEDIDOVENDA();
            //pedido.Carrinho = carrinho;
            //pedido.Itens = itens;

            //retorno.PEDIDOVENDA = pedido;
            return retorno;
        }

        public override async Task<List<string>> ValidacoesDoCarrinho(string codCarrinho)
        {
            List<string> lstErros = new List<string>();
            var Itens = await BuscarItensCarrinho(new BuscarItensCarrinhoCommand(codCarrinho, null));

            decimal valorTotalCarrinho = 0;

            foreach (var item in Itens) {
                if (item.PercDesc2 > 0)
                {
                    string sqlInto = $"SELECT PercentualDesconto FROM TBT_ITEM_CARRINHO_DESC WHERE CodCarrinho = '{codCarrinho}' AND SeqItemPedido = '{item.CodItemCarrinho}' AND Acumulador = '2'";
                    decimal valorTotalLiquido = await _sqlAsyncConnection.ExecuteScalarAsync<decimal>(sqlInto);
                    if (valorTotalLiquido == 0) {
                        lstErros.Add($"Não foi encontrado desconto para o item, {item.CodItemCarrinho} produto {item.CodProduto} ");
                    }
                }

                if (item.PercDesc3 > 0)
                {
                    string sqlInto = $"SELECT PercentualDesconto FROM TBT_ITEM_CARRINHO_DESC WHERE CodCarrinho = '{codCarrinho}' AND SeqItemPedido = '{item.CodItemCarrinho}' AND Acumulador = '3'";
                    decimal valorTotalLiquido = await _sqlAsyncConnection.ExecuteScalarAsync<decimal>(sqlInto);
                    if (valorTotalLiquido == 0)
                    {
                        lstErros.Add($"Não foi encontrado desconto para o item, {item.CodItemCarrinho} produto {item.CodProduto} ");
                    }
                }

                if (item.PercDesc4 > 0)
                {
                    string sqlInto = $"SELECT PercentualDesconto FROM TBT_ITEM_CARRINHO_DESC WHERE CodCarrinho = '{codCarrinho}' AND SeqItemPedido = '{item.CodItemCarrinho}' AND Acumulador = '4'";
                    decimal valorTotalLiquido = await _sqlAsyncConnection.ExecuteScalarAsync<decimal>(sqlInto);
                    if (valorTotalLiquido == 0)
                    {
                        lstErros.Add($"Não foi encontrado desconto para o item, {item.CodItemCarrinho} produto {item.CodProduto} ");
                    }
                }

                if (item.PercDesc5 > 0)
                {
                    string sqlInto = $"SELECT PercentualDesconto FROM TBT_ITEM_CARRINHO_DESC WHERE CodCarrinho = '{codCarrinho}' AND SeqItemPedido = '{item.CodItemCarrinho}' AND Acumulador = '5'";
                    decimal valorTotalLiquido = await _sqlAsyncConnection.ExecuteScalarAsync<decimal>(sqlInto);
                    if (valorTotalLiquido == 0)
                    {
                        lstErros.Add($"Não foi encontrado desconto para o item, {item.CodItemCarrinho} produto {item.CodProduto} ");
                    }
                }

                valorTotalCarrinho += item.QtdTotal * item.ValorTotalLiquido;
            }


            //################################################################################
            //ESSE BLOCO ESTA COMENTADO, POIS FOI VISTO QUE NÃO HA VALOR NA TABELA DE UF
            //string sql = $"SELECT " +
            //           "   UF.ValorMinimo " +
            //           " FROM TBT_UF " +
            //           " INNER JOIN TBT_ENDERECO_CLIENTE EC ON EC.UF = UF.Descricao " +
            //           " INNER JOIN TBT_CLIENTE CLI ON  CLI.CodPessoaCliente = EC.CodPessoaCliente " +
            //           " INNER JOIN TBT_CARRINHO C ON  C.CodPessoaCliente = CLI.CodPessoaCliente " +
            //           $" WHERE C.CodCarrinho = '{codCarrinho}';"; 
            //var ValorMinimo = await _sqlAsyncConnection.ExecuteScalarAsync<decimal>(sql);

            //if (ValorMinimo < valorTotalCarrinho)
            //{
            //    await AtualizaFreteCarrinho(codCarrinho, "F");
            //}
            //else {
            //    await AtualizaFreteCarrinho(codCarrinho, "C");
            //}
            //################################################################################





            //if (tipoFrete == null)
            //{
            //    lstErros.Add("Tipo de frete é obrigatório.");
            //    return lstErros;
            //}

            //sql = ManagerQuery.MakeSql("PRO_VALICAO_PEDIDO_GET", "VALIDACOES", new { CodCarrinho = codCarrinho });
            //ValidacoesPedido validacoesPedido = (await _sqlAsyncConnection.QueryAsync<ValidacoesPedido>(sql)).FirstOrDefault();

            //if (validacoesPedido != null)
            //{
            //    sql = $"SELECT ValorTotalLiquido FROM TBT_CARRINHO WHERE CodCarrinho = '{codCarrinho}';";
            //    decimal valorTotalLiquido = await _sqlAsyncConnection.ExecuteScalarAsync<decimal>(sql);


            //    if (tipoFrete == "C" && validacoesPedido.MinimoCIF > valorTotalLiquido)
            //    {
            //        lstErros.Add($"Valor mínimo de pedido é R$ {validacoesPedido.MinimoCIF.ToString("N2")} para tipo frete CIF ");
            //    }
            //    else if (tipoFrete == "F")
            //    {
            //        sql = $"SELECT CodSituacaoCliente FROM TBT_CARRINHO C" +
            //            $" INNER JOIN TBT_CLIENTE CLI ON CLI.CodPessoaCliente = C.CodPessoaCliente " +
            //            $" WHERE CodCarrinho = '{codCarrinho}';";
            //        string codSituacaoCliente = await _sqlAsyncConnection.ExecuteScalarAsync<string>(sql);

            //        if (codSituacaoCliente == "50" && validacoesPedido.MinimoFobClienteNovo > valorTotalLiquido)
            //        {
            //            lstErros.Add($"Valor mínimo de pedido para cliente novo é R$ {validacoesPedido.MinimoFob.ToString("N2")} para tipo frete FOB ");
            //        }

            //        if (validacoesPedido.MinimoFob > valorTotalLiquido)
            //        {
            //            lstErros.Add($"Valor mínimo de pedido é R$ {validacoesPedido.MinimoFob.ToString("N2")} para tipo frete FOB");
            //        }

            //    }
            //}

            return lstErros;
        }

        // Atenção: "virtual" (não override) — esconde o da base. Quem chama via ICarrinhoRepository cai no
        // PRO_ITEM_CARRINHO_GET do MobiliVendas.Core (sem PVL). Ver PedidoRepository.GetItensPedidos do Pegada.
        public virtual Task<ObservableCollection<ItemCommandResult>> BuscarItensCarrinho(BuscarItensCarrinhoCommand command)
            => BuscarItensCarrinho(command, true);

        private async Task<ObservableCollection<ItemCommandResult>> BuscarItensCarrinho(BuscarItensCarrinhoCommand command, bool comFoto)
        {
            string sql = ManagerQuery.MakeSql("PRO_ITEM_CARRINHO_GET", "Query", command);
            // Sem a subconsulta (se a consulta mudar e o padrão não casar, segue com foto - só fica mais lento).
            if (!comFoto)
                sql = SubconsultaFotoItem.Replace(sql, "NULL AS Imagem", 1);
            var itens = await _sqlAsyncConnection.QueryAsync<ItemCommandResult>(sql);
            foreach (var item in itens)
                PreencherMarkupsTela(item);
            await PreencherDescontoTotal(itens);
            return new ObservableCollection<ItemCommandResult>(itens);
        }

        private class PercentualDescontoItem
        {
            public string CodItem { get; set; }
            public decimal? Percentual { get; set; }
        }

        // Coluna "Desc. Total" (descontoTotalUI = carregaDescontoItemCarrinho, ItemCarrinho.m do PegadaIOS): cascata do
        // % financeiro (PercDesc1) com os descontos do ITEM_CARRINHO_DESC — a mesma conta do % Total da Edição de Preço.
        // Antes vinha do PRO_ITEM_CARRINHO_GET derivado de ValorUnitarioLiquido/ValorUnitario, que muda com o preço editado.
        private async Task PreencherDescontoTotal(List<ItemCommandResult> itens)
        {
            foreach (var codCarrinho in itens.Select(x => x.CodCarrinho).Where(x => !string.IsNullOrEmpty(x)).Distinct().ToList())
            {
                // PercDesc1 vem da condição de pagamento e pode estar gravado com vírgula ("1,5").
                var financeiros = await _sqlAsyncConnection.QueryAsync<PercentualDescontoItem>(
                    "SELECT CAST(CAST(CodItemCarrinho AS INTEGER) AS TEXT) AS CodItem, CAST(REPLACE(IFNULL(PercDesc1, 0), ',', '.') AS REAL) AS Percentual " +
                    "FROM TBT_ITEM_CARRINHO WHERE CodCarrinho = ?", codCarrinho);
                var descontos = await _sqlAsyncConnection.QueryAsync<PercentualDescontoItem>(
                    "SELECT SeqItemPedido AS CodItem, PercentualDesconto AS Percentual " +
                    "FROM TBT_ITEM_CARRINHO_DESC WHERE CodCarrinho = ? AND SeqItemPedido NOT LIKE '%.%'", codCarrinho);

                foreach (var item in itens.Where(x => x.CodCarrinho == codCarrinho))
                {
                    string codItem = ((int)item.CodItemCarrinho).ToString();
                    decimal financeiro = financeiros.FirstOrDefault(x => x.CodItem == codItem)?.Percentual ?? 0;
                    item.DescontoUI = Pegada.Core.ViewModels.DescontosItemCarrinho.CalcularTotal(
                        financeiro, descontos.Where(x => x.CodItem == codItem).Select(x => x.Percentual));
                }
            }
        }

        // Colunas Markup Cliente / Markup Aplicado (ItemCarrinhoTableViewController cellForRow, PegadaIOS): só aparecem
        // quando o markup do item é maior que 1; Cliente = markup do carrinho, Aplicado = markup do item (toUIString).
        private static void PreencherMarkupsTela(ItemCommandResult item)
        {
            if (item.Markup > 1)
            {
                decimal? markupCarrinho = decimal.TryParse(item.MarkupCliente, System.Globalization.NumberStyles.Any, System.Globalization.CultureInfo.InvariantCulture, out decimal valor) ? valor : (decimal?)null;
                item.MarkupCliente = markupCarrinho.HasValue ? FormatarMarkupTela(markupCarrinho.Value) : string.Empty;
                // Markup Aplicado arredondado para duas casas (2,227 -> 2,23); ajuste pedido para a tela, difere do toUIString do iOS.
                item.MarkupAplicado = item.Markup.ToString("N2", System.Globalization.CultureInfo.GetCultureInfo("pt-BR"));
            }
            else
            {
                item.MarkupCliente = string.Empty;
                item.MarkupAplicado = string.Empty;
            }
        }

        // NSNumberFormatterDecimalStyle do toUIString: separador de milhar e até 3 casas decimais.
        private static string FormatarMarkupTela(decimal valor)
        {
            return valor.ToString("#,##0.###", System.Globalization.CultureInfo.GetCultureInfo("pt-BR"));
        }

        // Quebra de carrinho (Carrinho.m quebraForCarrinho, PegadaIOS): mesma regra da base, mas com a query do Pegada,
        // que não exige item sem DataDisponibilidade. A base nunca achava o carrinho já aberto para item de Pronta Entrega
        // ('DISPONIVEL'/data do Estoque Futuro) e cada caixa incluída abria um carrinho novo.
        public override async Task<string> QuebrarPedido(QuebrarPedidoCommand command)
        {
            string sql = ManagerQuery.MakeSql("PRO_CARRINHO_QUEBRA", "Query", command);
            var carrinhos = await _sqlAsyncConnection.QueryAsync<TBT_CARRINHO>(sql);
            return carrinhos.Select(c => c.CodCarrinho).FirstOrDefault(c => !string.IsNullOrEmpty(c));
        }

        public virtual async Task<string> BuscarDepositoCarrinho(string codCarrinho)
        {
            string sql = "SELECT CASE WHEN UPPER(CodDeposito) = 'IMEDIATO' THEN 1 ELSE 2 END AS CodDeposito " +
                          "  FROM TBT_ITEM_CARRINHO " +
                         $"  WHERE CodCarrinho = '{codCarrinho}' " +
                          "  GROUP BY CodCarrinho " +
                          "  Order By CASE WHEN UPPER(CodDeposito) = 'IMEDIATO' THEN 2 ELSE 1 END; ";
            var carrinho = await _sqlAsyncConnection.QueryAsync<CarrinhoCommandResult>(sql);
            return carrinho.FirstOrDefault().CodDeposito;
        }

        public virtual async Task AtualizaDepositoCarrinho(string codCarrinho, string codDeposito)
        {
            string update = " UPDATE TBT_CARRINHO " +
                         $" SET CodDeposito = '{codDeposito}' " +
                         $" WHERE CodCarrinho = '{codCarrinho}' ; ";
            await _sqlAsyncConnection.ExecuteAsync(update);
        }

        public virtual async Task AtualizaFreteCarrinho(string codCarrinho, string tipoFrete)
        {
            string update = " UPDATE TBT_CARRINHO " +
                        $" SET CifFob = '{tipoFrete}' " +
                        $" WHERE CodCarrinho = '{codCarrinho}'; ";
            await _sqlAsyncConnection.ExecuteAsync(update);
        }

    }
}
