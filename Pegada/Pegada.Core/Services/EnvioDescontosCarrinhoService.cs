using System;
using System.Globalization;
using System.Linq;
using System.Threading.Tasks;
using MobiliVendas.Core.Domain.Repositories;
using MobiliVendas.Core.Domain.StaticObject;
using MobiliVendas.Core.Helpers;
using MobiliVendas.Core.Utils;
using Newtonsoft.Json;
using PegadaCarrinhoRepository = Pegada.Core.Repositories.CarrinhoRepository;

namespace Pegada.Core.Services
{
    // +enviaDescontosCarrinho: / +jsonDescontosCarrinho: (WebservicePedidoHelper.m, PegadaIOS): depois do CheckPedido,
    // se o carrinho tem registros na ITEM_CARRINHO_DESC, manda {"ITENS_DESC":[...]} ao putEnviaDescontos.
    // O iOS não lê o retorno nem trata erro: aqui também nada interrompe a transmissão, só fica no log.
    public static class EnvioDescontosCarrinhoService
    {
        public static async Task EnviarAsync(ICarrinhoRepository carrinhoRepository, IParametroSincronizacaoRepository parametroSincronizacaoRepository, string codCarrinho)
        {
            try
            {
                if (!(carrinhoRepository is PegadaCarrinhoRepository repositorio))
                    return;

                var itensDesc = await repositorio.BuscarItensDescParaEnvio(codCarrinho);
                if (itensDesc == null || itensDesc.Count == 0)
                    return;

                // iOS monta todos os valores como texto ("%@").
                var corpo = new
                {
                    ITENS_DESC = itensDesc.Select(d => new
                    {
                        CODCARRINHO = d.CodCarrinho,
                        SEQITEMPEDIDO = d.SeqItemPedido.ToString(CultureInfo.InvariantCulture),
                        CODDESCONTO = d.CodDesconto,
                        ACUMULADOR = d.Acumulador.ToString(CultureInfo.InvariantCulture),
                        PERCENTUALDESCONTO = (d.PercentualDesconto ?? 0).ToString("0.############", CultureInfo.InvariantCulture)
                    }).ToList()
                };

                string url = await UrlAsync(parametroSincronizacaoRepository);
                string body = JsonConvert.SerializeObject(corpo);
                TransmissaoLogger.Log($"EnviaDescontos: POST {url} (carrinho {codCarrinho}) {body}");
                var retorno = await RestApiHelper.PostStringAsync(url, body, false, false);
                TransmissaoLogger.Log($"EnviaDescontos: carrinho {codCarrinho} retorno {JsonConvert.SerializeObject(retorno)}");
            }
            catch (Exception ex)
            {
                TransmissaoLogger.Log($"EnviaDescontos: carrinho {codCarrinho} erro {ex.Message}");
            }
        }

        // urlDescontosCarrinho: no MV, o serviço de upload do projeto (UPLOADURL) + /putEnviaDescontos.
        private static async Task<string> UrlAsync(IParametroSincronizacaoRepository parametroSincronizacaoRepository)
        {
            string baseUrl = await parametroSincronizacaoRepository.BuscarValorParametro(ParametrosSistema.UPLOADURL);
            return $"{baseUrl}/putEnviaDescontos";
        }
    }
}
