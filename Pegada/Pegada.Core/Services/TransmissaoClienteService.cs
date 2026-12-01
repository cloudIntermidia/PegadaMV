using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using MobiliVendas.Core.Domain.Commands.Results;
using MobiliVendas.Core.Domain.Repositories;
using MobiliVendas.Core.Domain.StaticObject;
using MobiliVendas.Core.Helpers;
using MobiliVendas.Core.Utils;
using PegadaClienteRepository = Pegada.Core.Repositories.ClienteRepository;

namespace Pegada.Core.Services
{
    // Envio de cadastro de cliente ← -transmiteCadastros (CadastroViewController / EdicaoAtendimentoViewController, PegadaIOS)
    // e +transmitirPessoa: (WebservicePedidoHelper.m). O PutCliente do Pegada_upload espera o JSON do iOS ({"PESSOA":...}),
    // sem compactação; o ServiceUtility.TransmitirCliente do shared manda outro formato compactado e o servidor recusa.
    public static class TransmissaoClienteService
    {
        private static PegadaClienteRepository Repositorio(IClienteRepository clienteRepository) =>
            clienteRepository as PegadaClienteRepository ?? throw new InvalidOperationException("IClienteRepository do Pegada não registrado.");

        // -limpaCadastros + -ajustaCadastroClientePreposto: só o -transmiteCadastros do CadastroViewController (Negócio > Clientes)
        // roda isso antes de listar; o do EdicaoAtendimentoViewController não.
        public static async Task PrepararCadastrosParaTransmissao(IClienteRepository clienteRepository, string codPessoaUsuario, string codTipoPessoaUsuario)
        {
            var repositorio = Repositorio(clienteRepository);
            await repositorio.DeletarCadastroErrado();
            await repositorio.AjustarCadastroClientePreposto(codPessoaUsuario, codTipoPessoaUsuario);
        }

        // +clientesInDigitacao (Cliente.m)
        public static Task<List<ClienteCommandResult>> BuscarClientesEmDigitacao(IClienteRepository clienteRepository) =>
            Repositorio(clienteRepository).BuscarClientesEmDigitacao();

        public static async Task<WcfModelResult> TransmitirCliente(IClienteRepository clienteRepository, IParametroSincronizacaoRepository parametroSincronizacaoRepository, string codPessoaCliente)
        {
            if (!(clienteRepository is PegadaClienteRepository repositorio))
                throw new InvalidOperationException("IClienteRepository do Pegada não registrado.");

            // +transmitirPessoa: — qualquer exceção (montagem, rede, retorno) vira
            // "WebservicePedidoHelper_NaoFoiPossivelTransmitirCadastro".
            try
            {
                string body = await repositorio.MontarJsonTransmissaoCliente(codPessoaCliente);

                var baseUrl = await parametroSincronizacaoRepository.BuscarValorParametro(Settings.UploadUrl);
                if (string.IsNullOrEmpty(baseUrl))
                    baseUrl = await parametroSincronizacaoRepository.BuscarValorParametro(ParametrosSistema.UPLOADURL);

                var url = $"{baseUrl}/PutCliente";
                TransmissaoLogger.Log($"TransmitirCliente: {codPessoaCliente} JSON {body}");
                var retorno = await RestApiHelper.PostStringAsync(url, body, false, false);
                TransmissaoLogger.Log($"TransmitirCliente: {codPessoaCliente} retorno {Newtonsoft.Json.JsonConvert.SerializeObject(retorno)}");
                return new WcfModelResult(retorno);
            }
            catch (Exception ex)
            {
                TransmissaoLogger.Log($"TransmitirCliente: {codPessoaCliente} erro {ex}");
                throw new TransmissaoClienteException(new TranslateExtension().GetMessage("PegCadClienteNaoFoiPossivelTransmitir"));
            }
        }

        // Transmite os clientes em digitação como o iOS: no primeiro erro interrompe e lança a mensagem do iOS
        // (ITM002 = CNPJ já cadastrado; outros = "Problema na transmissão do Cliente." + código + exceção do servidor).
        // Devolve a mensagem de sucesso com a razão social dos transmitidos.
        public static async Task<string> TransmitirClientes(IClienteRepository clienteRepository, IParametroSincronizacaoRepository parametroSincronizacaoRepository, IEnumerable<ClienteCommandResult> clientes)
        {
            var traducao = new TranslateExtension();
            string clientesOk = "";

            foreach (var cliente in clientes)
            {
                var resultado = await TransmitirCliente(clienteRepository, parametroSincronizacaoRepository, cliente.CodPessoaCliente);
                string sucesso = resultado.SUCCESS?.ToString() ?? "";
                string codMensagem = resultado.CODMENSAGEM?.ToString() ?? "";

                if (sucesso.ToUpper() == "TRUE")
                {
                    // Defeito #21850 (iOS): situação 51 + CodPessoaERP com o CODIGO devolvido.
                    await clienteRepository.AtualizarClienteIntegrado(cliente.CodPessoaCliente, resultado.CODIGO?.ToString());
                    clientesOk += $"\n{cliente.RazaoSocial}";
                }
                else if (codMensagem == "ITM002")
                {
                    throw new TransmissaoClienteException(traducao.GetMessage("PegCadClienteClienteJaExiste"));
                }
                else
                {
                    throw new TransmissaoClienteException($"{traducao.GetMessage("PegCadClienteProblemaTransCliente")} {resultado.CODIGO}  \n{resultado.EXCEPTION}");
                }
            }

            return $"{traducao.GetMessage("PegCadClienteTransClienteList")}\n{traducao.GetMessage("PegCadClienteTransClienteList2")}\n{clientesOk}";
        }
    }

    public class TransmissaoClienteException : Exception
    {
        public TransmissaoClienteException(string message) : base(message) { }
    }
}
