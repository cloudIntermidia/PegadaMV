using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Threading.Tasks;
using MobiliVendas.Core.Domain.Commands.Inputs;
using MobiliVendas.Core.Domain.Commands.Results;
using MobiliVendas.Core.Infra.DataContext;
using Newtonsoft.Json;

namespace Pegada.Core.Repositories
{
    public class ClienteRepository : MobiliVendas.Core.Infra.Repositories.ClienteRepository
    {
        public ClienteRepository(ISqliteConnection context) : base(context)
        {
        }


        public override async Task<ClienteCommandResult> BuscarCliente(BuscarClienteCommand command)
        {
            string sql = ManagerQuery.MakeSql("PRO_CLIENTES_GET", "Query", command);
            var result = await _sqlAsyncConnection.QueryAsync<ClienteCommandResult>(sql);
            return result.FirstOrDefault();
        }

        #region JSON do PutCliente ← +jsonDataForCliente: (WebservicePedidoHelper.m, PegadaIOS)

        // O PutCliente do Pegada_upload lê root["PESSOA"] e, dentro dele, "CLIENTE" (com "ENDERECOS"), "REPRESENTANTE",
        // "REFERENCIA" e "CONTATO", em JSON puro (sem compactar). O formato do shared (WcfClienteModelInput) não serve.
        // Chaves e valores seguem o iOS literalmente, inclusive "IncricaoEstadual" (sic), Custom2/Custom3 e
        // CodSituacaoCliente fixo em "51". Campos opcionais só entram quando têm valor, como os "if (c.x)" do iOS.
        public async Task<string> MontarJsonTransmissaoCliente(string codPessoaCliente)
        {
            var p = (await _sqlAsyncConnection.QueryAsync<PessoaTransmissao>(
                "SELECT CodPessoa, Nome, CodTipoPessoa, CodPessoaAFV, IFNULL(ID, 0) AS ID FROM TBT_PESSOA WHERE CodPessoa = ?",
                codPessoaCliente)).FirstOrDefault();

            var c = (await _sqlAsyncConnection.QueryAsync<ClienteTransmissao>(
                "SELECT CodPessoaCliente, RazaoSocial, NomeFantasia, CNPJ, CodGrupoCliente, CodCategoriaCliente, Contato, " +
                "       Telefone1, Telefone2, Email, EmailNFE, InscricaoEstadual, " +
                "       IFNULL(NULLIF(IntFatAntecipado, ''), IndFatAntecipado) AS IndFatAntecipado, IndFatParcial, " +
                "       Suframa, DataValidadeSuframa, DiasFatAntecipado, CodClasseRisco, CodCondicaoPagamento, DataCadastro, " +
                "       RTRIM(CodPais) AS CodPais, CodigoBanco, CodigoAgencia, DigitoAgencia, ContaCorrente, DigitoConta, " +
                "       NomeTitularConta, NomeBanco, TipoChavePix, ChavePix " +
                "  FROM TBT_CLIENTE WHERE CodPessoaCliente = ?",
                codPessoaCliente)).FirstOrDefault();

            if (p == null || c == null)
                throw new Exception(string.Format(new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("ClienteMsgNaoEncontradoTransmissao"), codPessoaCliente));

            // Endereco +enderecoWithClienteUpload: (consulta literal do iOS). O iOS lê só a PRIMEIRA linha
            // ("if (sqlite3_step == SQLITE_ROW)") e não lê IndPrincipal/IndEntrega/IndCobranca, que vão sempre 0.
            var enderecos = (await _sqlAsyncConnection.QueryAsync<EnderecoTransmissao>(
                "SELECT E.CodPessoaCliente, IFNULL(E.SeqEndereco, 0) AS SeqEndereco, E.UF, E.Cidade, E.Endereco, E.Numero, " +
                "       E.Complemento, E.Bairro, E.CEP, M.CodMunicipio " +
                "  FROM TBT_ENDERECO_CLIENTE E " +
                "  LEFT JOIN TBT_MUNICIPIO M ON M.NomeMunicipio = E.Cidade " +
                " WHERE E.CodPessoaCliente = ? " +
                " LIMIT 1",
                codPessoaCliente)).Take(1);

            var contatos = await _sqlAsyncConnection.QueryAsync<ContatoTransmissao>(
                "SELECT Nome, Cargo, Email, DataNascimento, IFNULL(SeqContato, 0) AS SeqContato, Telefone, CodPessoaCliente, " +
                "       IFNULL(CopiaPedido, 0) AS CopiaPedido, IFNULL(CopiaBoleto, 0) AS CopiaBoleto, IFNULL(ID, 0) AS ID, " +
                "       IFNULL(IndExcluido, 0) AS IndExcluido, AlertaPagamento, AlertaVencimento, RecebeMarketing, " +
                "       IFNULL(IndEditado, 0) AS IndEditado " +
                "  FROM TBT_CONTATO WHERE CodPessoaCliente = ?",
                codPessoaCliente);

            var marcas = await _sqlAsyncConnection.QueryAsync<MarcaTransmissao>(
                "SELECT CodMarca, CodPessoaCliente, CodPessoaRepresentante, CodPessoaVendedor, IFNULL(IndBloqueioPedido, 0) AS IndBloqueioPedido " +
                "  FROM TBT_MARCA_CLIENTE WHERE CodPessoaCliente = ? AND CodPessoaRepresentante IS NOT NULL",
                codPessoaCliente);

            // CLIENTE
            var cliente = new Dictionary<string, object>();
            cliente["ImportadoERP"] = 0;
            cliente["CodPessoaCliente"] = Texto(c.CodPessoaCliente);
            cliente["RazaoSocial"] = Texto(c.RazaoSocial);
            Opcional(cliente, "NomeFantasia", c.NomeFantasia);
            cliente["CNPJ"] = Texto(c.CNPJ);
            Opcional(cliente, "CodGrupoCliente", c.CodGrupoCliente);
            cliente["IndFatParcial"] = Inteiro(c.IndFatParcial).ToString();
            cliente["Custom3"] = Inteiro(c.IndFatAntecipado).ToString();
            Opcional(cliente, "CodClasseRisco", c.CodClasseRisco);
            Opcional(cliente, "Custom2", c.CodCondicaoPagamento);
            cliente["CodSituacaoCliente"] = "51";
            Opcional(cliente, "CodCategoriaCliente", c.CodCategoriaCliente);
            Opcional(cliente, "DiasFatAntecipado", c.DiasFatAntecipado);
            // Cadastros antigos do app foram gravados só com EmailNFE.
            Opcional(cliente, "Email", string.IsNullOrWhiteSpace(c.Email) ? c.EmailNFE : c.Email);
            Opcional(cliente, "DataEmissao", DataIOS(c.DataCadastro));
            Opcional(cliente, "EmailNFE", c.EmailNFE);
            Opcional(cliente, "IncricaoEstadual", c.InscricaoEstadual);
            Opcional(cliente, "CodCondicaoPagamento", c.CodCondicaoPagamento);
            if (Inteiro(c.IndFatAntecipado) != 0)
                cliente["IndFatAntecipado"] = Inteiro(c.IndFatAntecipado).ToString();
            if (Inteiro(c.IndFatParcial) != 0)
                cliente["IndFatParcial"] = Inteiro(c.IndFatParcial).ToString();
            Opcional(cliente, "Telefone", c.Telefone1);
            Opcional(cliente, "Fax", c.Telefone2);
            Opcional(cliente, "Contato", c.Contato);
            Opcional(cliente, "Suframa", c.Suframa);
            Opcional(cliente, "CodPais", c.CodPais);
            Opcional(cliente, "CodigoBanco", c.CodigoBanco);
            Opcional(cliente, "CodigoAgencia", c.CodigoAgencia);
            Opcional(cliente, "DigitoAgencia", c.DigitoAgencia);
            Opcional(cliente, "ContaCorrente", c.ContaCorrente);
            Opcional(cliente, "DigitoConta", c.DigitoConta);
            Opcional(cliente, "NomeTitularConta", c.NomeTitularConta);
            Opcional(cliente, "NomeBanco", c.NomeBanco);
            Opcional(cliente, "TipoChavePix", c.TipoChavePix);
            Opcional(cliente, "ChavePix", c.ChavePix);
            Opcional(cliente, "DataValidadeSuframa", DataIOS(c.DataValidadeSuframa)); // clientesInDigitacao: toDate

            var listaEnderecos = new List<Dictionary<string, object>>();
            foreach (var e in enderecos)
            {
                var endereco = new Dictionary<string, object>();
                endereco["CodPessoaCliente"] = Texto(e.CodPessoaCliente);
                endereco["SeqEndereco"] = e.SeqEndereco;
                Opcional(endereco, "UF", e.UF);
                Opcional(endereco, "Cidade", e.Cidade);
                Opcional(endereco, "Endereco", e.Endereco);
                // iOS: "ajusta campo numero, para nao ter caracter ".""
                Opcional(endereco, "Numero", e.Numero?.Split('.')[0]);
                Opcional(endereco, "Complemento", e.Complemento);
                Opcional(endereco, "Bairro", e.Bairro);
                Opcional(endereco, "Cep", CepIOS(e.CEP));
                Opcional(endereco, "CodMunicipio", e.CodMunicipio);
                endereco["IndPrincipal"] = 0;
                endereco["IndEntrega"] = 0;
                endereco["IndCobranca"] = 0;
                listaEnderecos.Add(endereco);
            }
            cliente["ENDERECOS"] = listaEnderecos;

            // PESSOA
            var pessoa = new Dictionary<string, object>();
            pessoa["CodPessoa"] = Texto(p.CodPessoa);
            pessoa["Nome"] = Texto(p.Nome);
            pessoa["CodTipoPessoa"] = Texto(p.CodTipoPessoa);
            // No cadastro novo o iOS grava CodPessoaAFV = CodPessoa (Cliente.m, INSERT INTO PESSOA); o MV deixa NULL no banco.
            pessoa["CodPessoaAFV"] = string.IsNullOrEmpty(p.CodPessoaAFV) ? Texto(p.CodPessoa) : p.CodPessoaAFV;
            pessoa["IndAtivo"] = 1;
            pessoa["ImportadoERP"] = p.ID > 0 ? 2 : 0; // Defeito #21540: atualizado transmite com 2
            pessoa["CLIENTE"] = cliente;

            var listaContatos = new List<Dictionary<string, object>>();
            foreach (var ct in contatos)
            {
                var contato = new Dictionary<string, object>();
                contato["CodPessoaCliente"] = Texto(ct.CodPessoaCliente);
                Opcional(contato, "Nome", ct.Nome);
                Opcional(contato, "Cargo", ct.Cargo);
                Opcional(contato, "Email", ct.Email);
                Opcional(contato, "DataNascimento", DataIOS(ct.DataNascimento));
                if (ct.SeqContato != 0)
                    contato["SeqContato"] = ct.SeqContato.ToString();
                Opcional(contato, "Telefone", ct.Telefone);
                contato["IndExcluido"] = ct.IndExcluido.ToString();
                contato["CopiaPedido"] = ct.CopiaPedido == 1 ? "1" : "0";
                contato["CopiaBoleto"] = ct.CopiaBoleto == 1 ? "1" : "0";
                contato["ImportadoERP"] = ct.ID == 0 ? 0 : (ct.IndEditado == 1 ? 2 : 1);
                Opcional(contato, "AlertaPagamento", ct.AlertaPagamento);
                Opcional(contato, "AlertaVencimento", ct.AlertaVencimento);
                Opcional(contato, "RecebeMarketing", ct.RecebeMarketing);
                listaContatos.Add(contato);
            }
            pessoa["CONTATO"] = listaContatos;

            // Referências comerciais ainda não existem no MV (sem tabela local): vai lista vazia, como o iOS sem referências.
            pessoa["REFERENCIA"] = new List<Dictionary<string, object>>();

            // No iOS cada marca grava a mesma chave "REPRESENTANTE" no dicionário: vale a última.
            foreach (var m in marcas)
            {
                var marca = new Dictionary<string, object>();
                marca["CodMarca"] = Texto(m.CodMarca);
                marca["CodPessoaCliente"] = Texto(m.CodPessoaCliente);
                marca["CodPessoaRepresentante"] = Texto(m.CodPessoaVendedor); // solicitação Alcione #13105
                marca["CodPessoaGerente"] = m.CodPessoaRepresentante;
                marca["CodPessoaPreposto"] = Texto(m.CodPessoaVendedor);
                marca["IndBloqueioPedido"] = m.IndBloqueioPedido;
                pessoa["REPRESENTANTE"] = marca;
            }

            var post = new Dictionary<string, object> { ["PESSOA"] = pessoa };
            return JsonConvert.SerializeObject(post);
        }

        // [NSString stringWithFormat:@"%@", x] do iOS: nil vira "(null)".
        private static string Texto(string valor) => valor ?? "(null)";

        // "if (x) { add }" do iOS: só NULL fica de fora; texto vazio ("") vai, como no iOS.
        private static void Opcional(Dictionary<string, object> dic, string chave, string valor)
        {
            if (valor != null)
                dic[chave] = valor;
        }

        // Endereco +enderecoWithClienteUpload: lê o CEP com sqlite3_column_int e manda nil quando dá 0 (Defeito #19015).
        // O cadastro do iOS grava o CEP sem "." e "-" (cepWithoutHifen); o do MV grava com máscara (91030-140),
        // então tira os mesmos caracteres antes de converter, senão o column_int pararia no "-".
        private static string CepIOS(string valor)
        {
            if (valor == null)
                return null;

            var cep = valor.Replace(".", "").Replace("-", "").TrimStart();
            int fim = 0;
            if (fim < cep.Length && (cep[fim] == '-' || cep[fim] == '+'))
                fim++;
            while (fim < cep.Length && char.IsDigit(cep[fim]))
                fim++;

            if (!long.TryParse(cep.Substring(0, fim), NumberStyles.AllowLeadingSign, CultureInfo.InvariantCulture, out var numero))
                return null;

            int nrCep = unchecked((int)numero);
            return nrCep != 0 ? nrCep.ToString(CultureInfo.InvariantCulture) : null;
        }

        private static int Inteiro(string valor) =>
            int.TryParse(valor?.Trim(), NumberStyles.Integer, CultureInfo.InvariantCulture, out var n) ? n : 0;

        // NSString -toDate + "%@" do NSDate no iOS: lê a data no fuso do aparelho e escreve em UTC
        // ("yyyy-MM-dd HH:mm:ss +0000"). Data que não converte não é enviada, como o nil do iOS.
        private static string DataIOS(string valor)
        {
            if (string.IsNullOrWhiteSpace(valor))
                return null;

            var formatos = new[] { "yyyy-MM-ddTHH:mm:ss", "yyyy-MM-dd HH:mm:ss", "yyyy-MM-ddTHH:mm:ss.fff", "yyyy-MM-dd HH:mm:ss.fff", "yyyy-MM-dd", "dd/MM/yyyy", "dd/MM/yyyy HH:mm:ss" };
            if (!DateTime.TryParseExact(valor.Trim(), formatos, CultureInfo.InvariantCulture, DateTimeStyles.AssumeLocal, out var data))
                return null;

            return data.ToUniversalTime().ToString("yyyy-MM-dd HH:mm:ss", CultureInfo.InvariantCulture) + " +0000";
        }

        private class PessoaTransmissao
        {
            public string CodPessoa { get; set; }
            public string Nome { get; set; }
            public string CodTipoPessoa { get; set; }
            public string CodPessoaAFV { get; set; }
            public long ID { get; set; }
        }

        private class ClienteTransmissao
        {
            public string CodPessoaCliente { get; set; }
            public string RazaoSocial { get; set; }
            public string NomeFantasia { get; set; }
            public string CNPJ { get; set; }
            public string CodGrupoCliente { get; set; }
            public string CodCategoriaCliente { get; set; }
            public string Contato { get; set; }
            public string Telefone1 { get; set; }
            public string Telefone2 { get; set; }
            public string Email { get; set; }
            public string EmailNFE { get; set; }
            public string InscricaoEstadual { get; set; }
            public string IndFatAntecipado { get; set; }
            public string IndFatParcial { get; set; }
            public string Suframa { get; set; }
            public string DataValidadeSuframa { get; set; }
            public string DiasFatAntecipado { get; set; }
            public string CodClasseRisco { get; set; }
            public string CodCondicaoPagamento { get; set; }
            public string DataCadastro { get; set; }
            public string CodPais { get; set; }
            public string CodigoBanco { get; set; }
            public string CodigoAgencia { get; set; }
            public string DigitoAgencia { get; set; }
            public string ContaCorrente { get; set; }
            public string DigitoConta { get; set; }
            public string NomeTitularConta { get; set; }
            public string NomeBanco { get; set; }
            public string TipoChavePix { get; set; }
            public string ChavePix { get; set; }
        }

        private class EnderecoTransmissao
        {
            public string CodPessoaCliente { get; set; }
            public int SeqEndereco { get; set; }
            public string UF { get; set; }
            public string Cidade { get; set; }
            public string Endereco { get; set; }
            public string Numero { get; set; }
            public string Complemento { get; set; }
            public string Bairro { get; set; }
            public string CEP { get; set; }
            public string CodMunicipio { get; set; }
        }

        private class ContatoTransmissao
        {
            public string Nome { get; set; }
            public string Cargo { get; set; }
            public string Email { get; set; }
            public string DataNascimento { get; set; }
            public int SeqContato { get; set; }
            public string Telefone { get; set; }
            public string CodPessoaCliente { get; set; }
            public int CopiaPedido { get; set; }
            public int CopiaBoleto { get; set; }
            public long ID { get; set; }
            public int IndExcluido { get; set; }
            public string AlertaPagamento { get; set; }
            public string AlertaVencimento { get; set; }
            public string RecebeMarketing { get; set; }
            public int IndEditado { get; set; }
        }

        private class MarcaTransmissao
        {
            public string CodMarca { get; set; }
            public string CodPessoaCliente { get; set; }
            public string CodPessoaRepresentante { get; set; }
            public string CodPessoaVendedor { get; set; }
            public int IndBloqueioPedido { get; set; }
        }

        #endregion

        #region Transmissão de cadastros ← -transmiteCadastros (CadastroViewController / EdicaoAtendimentoViewController, PegadaIOS)

        // Cliente clienteWithCodPessoaCliente: (transmitirCarrinhosChecados, PegadaIOS): situação e classe de risco do
        // cliente do carrinho, lidas antes de transmitir (situação 50 = cadastro novo ainda não enviado).
        public async Task<ClienteCommandResult> BuscarSituacaoClienteParaTransmissao(string codPessoaCliente)
        {
            var lista = await _sqlAsyncConnection.QueryAsync<ClienteCommandResult>(
                "SELECT CodPessoaCliente, RazaoSocial, CodSituacaoCliente, CodClasseRisco FROM TBT_CLIENTE WHERE CodPessoaCliente = ?",
                codPessoaCliente);
            return lista.FirstOrDefault();
        }

        // +clientesInDigitacao (Cliente.m): defaultSelect + WHERE c.CodSituacaoCliente = '50' — todos os clientes em
        // digitação, sem filtro de representante (a consulta PRO_CLIENTES_NOVOS_GET do shared filtrava por marca/vendedor).
        public async Task<List<ClienteCommandResult>> BuscarClientesEmDigitacao()
        {
            return await _sqlAsyncConnection.QueryAsync<ClienteCommandResult>(
                "SELECT c.CodPessoaCliente, c.RazaoSocial, c.NomeFantasia, c.CNPJ, c.CodSituacaoCliente " +
                "  FROM TBT_CLIENTE c " +
                " INNER JOIN TBT_PESSOA p ON c.CodPessoaCliente = p.CodPessoa " +
                "  LEFT JOIN TBT_ENDERECO_CLIENTE ec ON c.CodPessoaCliente = ec.CodPessoaCliente and ec.IndPrincipal = 1 " +
                " WHERE c.CodSituacaoCliente = '50' ");
        }

        // -limpaCadastros → +deletaCadastroErrado (Cliente.m): apaga cliente em digitação sem endereço.
        public async Task DeletarCadastroErrado()
        {
            try
            {
                await _sqlAsyncConnection.ExecuteAsync(
                    " DELETE FROM TBT_CLIENTE " +
                    " WHERE TBT_CLIENTE.CodSituacaoCliente = '50' " +
                    " AND NOT EXISTS ( " +
                    " SELECT * FROM TBT_ENDERECO_CLIENTE " +
                    " WHERE TBT_ENDERECO_CLIENTE.CodPessoaCliente = TBT_CLIENTE.CodPessoaCliente " +
                    " )");
            }
            catch (Exception ex)
            {
                // iOS só registra a falha do sqlite3_exec e segue.
                System.Diagnostics.Debug.WriteLine($"deletaCadastroErrado: {ex.Message}");
            }
        }

        // -ajustaCadastroClientePreposto (CadastroViewController.m): cliente em digitação sem MARCA_CLIENTE ganha a marca
        // do usuário (representante "2" → primeiro preposto dele; preposto → o representante dele).
        public async Task AjustarCadastroClientePreposto(string codPessoaUsuario, string codTipoPessoaUsuario)
        {
            // +clienteWithOutPreposto
            var clientes = await _sqlAsyncConnection.QueryAsync<CodigoTransmissao>(
                "SELECT CodPessoaCliente AS Codigo FROM TBT_CLIENTE " +
                " WHERE TBT_CLIENTE.CodSituacaoCliente = '50' " +
                " AND NOT EXISTS ( " +
                " SELECT * FROM TBT_MARCA_CLIENTE MC " +
                " WHERE MC.CodPessoaCliente = TBT_CLIENTE.CodPessoaCliente " +
                " )");

            foreach (var c in clientes)
            {
                if (codTipoPessoaUsuario == "2")
                {
                    // MarcaCliente +prepostoForRepresentante:. O iOS filtra também "MC.IndAtivo = 1", coluna que a
                    // TBT_MARCA_CLIENTE do MV não tem.
                    var preposto = await _sqlAsyncConnection.QueryAsync<CodigoTransmissao>(
                        " SELECT DISTINCT P.CodPessoa AS Codigo, P.Nome " +
                        " FROM TBT_PESSOA P " +
                        " JOIN TBT_MARCA_CLIENTE MC ON MC.CodPessoaVendedor = P.CodPessoa " +
                        " WHERE MC.CodPessoaRepresentante = ? " +
                        " ORDER BY P.Nome ASC ",
                        codPessoaUsuario);

                    if (preposto.Count > 0)
                        await SalvarMarcaCliente(c.Codigo, codPessoaUsuario, preposto[0].Codigo);
                }
                else
                {
                    // MarcaCliente +representanteForPreposto:
                    var rep = (await _sqlAsyncConnection.QueryAsync<CodigoTransmissao>(
                        " SELECT P.CodPessoa AS Codigo, P.Nome " +
                        " FROM TBT_PESSOA P " +
                        " WHERE CodPessoa IN (SELECT CodPessoaRepresentante " +
                        "                       FROM TBT_MARCA_CLIENTE " +
                        "                      WHERE CodPessoaVendedor = ?) ",
                        codPessoaUsuario)).FirstOrDefault();

                    await SalvarMarcaCliente(c.Codigo, rep?.Codigo, codPessoaUsuario);
                }
            }
        }

        // Cliente +salvarMarcaCliente: (CodMarca fixo '1' e ID 0, como no iOS). Falha (ex.: representante nulo) só é
        // registrada, como o ROLLBACK + log do iOS.
        private async Task SalvarMarcaCliente(string codPessoaCliente, string codPessoaRepresentante, string codPessoaVendedor)
        {
            try
            {
                await _sqlAsyncConnection.ExecuteAsync(
                    "INSERT INTO TBT_MARCA_CLIENTE " +
                    " ( CodMarca, CodPessoaCliente, CodPessoaRepresentante, CodPessoaVendedor, CodPessoaVendedorSeg, " +
                    "   CodTabelaPreco, CodCondicaoPagamento, CodFormaPagamento, CodListaPreco, CodTransportadora, CodRedespacho, " +
                    "   IndBloqueioPedido, TnsPedido, AcePar, Custom1, Custom2, Custom3, ID ) " +
                    " values('1', ?, ?, ?, ?, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL, NULL, NULL, NULL, '0') ",
                    codPessoaCliente, codPessoaRepresentante, codPessoaVendedor, codPessoaVendedor);
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"salvarMarcaCliente: {ex.Message}");
            }
        }

        private class CodigoTransmissao
        {
            public string Codigo { get; set; }
            public string Nome { get; set; }
        }

        #endregion
    }
}
