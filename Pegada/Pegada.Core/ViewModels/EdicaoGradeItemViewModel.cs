using Acr.UserDialogs;
using MobiliVendas.Core.Domain.Commands.Results;
using MobiliVendas.Core.Utils;
using MobiliVendas.Core.ViewModels;
using Pegada.Core.Repositories;
using Prism.Mvvm;
using Rg.Plugins.Popup.Services;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Globalization;
using System.Linq;
using System.Threading.Tasks;
using System.Windows.Input;
using Xamarin.Forms;

namespace Pegada.Core.ViewModels
{
    // Uma numeração da grade (coluna com "+", tamanho, quantidade e "-" do EdicaoGradeItemCarrinho do PegadaIOS).
    public class GradeItemLinha : BindableBase
    {
        private int _qtd;

        public string CodDerivacao { get; set; }
        public string Descricao { get; set; }
        // Tamanho mostrado no cabeçalho: cliente de outro país vê o do país (grade EX), os demais o BR (Descricao).
        public string DescricaoExibicao { get; set; }
        public int Qtd { get => _qtd; set => SetProperty(ref _qtd, value); }

        // Estoque Avulso: máximo de pares do tamanho (saldo da caixa); null = sem limite (item normal).
        public int? Maximo { get; set; }
        public bool TemMaximo => Maximo.HasValue;
        // Avulso ganha a linha do máximo entre a quantidade e o "-".
        public double AlturaColuna => TemMaximo ? 169 : 138;
        public Rectangle BoundsMenos => new Rectangle(5, TemMaximo ? 134 : 103, 60, 35);

        public ICommand MaisCommand { get; set; }
        public ICommand MenosCommand { get; set; }
    }

    // Tela "Alteração de Grade" aberta pelo botão EDITAR dos itens do carrinho (EdicaoGradeItemCarrinho do PegadaIOS).
    public class EdicaoGradeItemViewModel : ViewModelBase
    {
        private static readonly CultureInfo PtBr = new CultureInfo("pt-BR");

        private readonly EdicaoGradeItemRepository _repositorio;
        private CarrinhoCommandResult _carrinho;
        private List<ItemCommandResult> _itens;
        private List<int> _tamanhosPossiveis = new List<int>();
        // Item do Estoque Avulso da PE: edita por par, travado no saldo de cada tamanho, sem corrugado/encaixotamento.
        private bool _avulso;
        public bool Avulso { get => _avulso; private set { SetProperty(ref _avulso, value); RaisePropertyChanged(nameof(BoundsPopup)); RaisePropertyChanged(nameof(BoundsGrade)); } }
        public Rectangle BoundsPopup => new Rectangle(0.5, 0.5, 830, _avulso ? 347 : 316);
        public Rectangle BoundsGrade => new Rectangle(162, 141, 650, _avulso ? 173 : 142);

        private string _descricao;
        public string Descricao { get => _descricao; set => SetProperty(ref _descricao, value); }

        private string _valorUnitario;
        public string ValorUnitario { get => _valorUnitario; set => SetProperty(ref _valorUnitario, value); }

        private string _tamanhos;
        public string Tamanhos { get => _tamanhos; set => SetProperty(ref _tamanhos, value); }

        private bool _tamanhosVisivel;
        public bool TamanhosVisivel { get => _tamanhosVisivel; set => SetProperty(ref _tamanhosVisivel, value); }

        private int _qtdCaixas = 1;
        public int QtdCaixas { get => _qtdCaixas; set { SetProperty(ref _qtdCaixas, value); RaisePropertyChanged(nameof(QtdTotal)); } }

        public int QtdTotal => Linhas.Sum(l => l.Qtd) * QtdCaixas;

        public ObservableCollection<GradeItemLinha> Linhas { get; } = new ObservableCollection<GradeItemLinha>();

        public ICommand CancelarCommand { get; }
        public ICommand SalvarCommand { get; }

        public EdicaoGradeItemViewModel(EdicaoGradeItemRepository repositorio) : base()
        {
            _repositorio = repositorio;
            CancelarCommand = new Command(Cancelar);
            SalvarCommand = new Command(Salvar);
        }

        // Retorna false quando a edição não deve abrir (itens de grades diferentes marcados).
        public async Task<bool> Init(CarrinhoCommandResult carrinho, List<ItemCommandResult> itensMarcados)
        {
            _carrinho = carrinho;
            _itens = itensMarcados;
            var primeiro = _itens[0];

            Avulso = await _repositorio.ItemEhAvulso(primeiro.CodCarrinho, primeiro.CodItemCarrinho);
            if (!_avulso && !carrinho.NaoEProntaEntrega)
            {
                await UserDialogs.Instance.AlertAsync("Na Pronta Entrega só itens de Estoque Avulso podem ser editados.", new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("GlobalAtencaoIOS"));
                return false;
            }
            if (_avulso && _itens.Count > 1)
            {
                await UserDialogs.Instance.AlertAsync("Itens de Estoque Avulso são editados um por vez. Marque somente um item.", new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("GlobalAtencaoIOS"));
                return false;
            }
            Dictionary<string, int> maximoAvulso = _avulso
                ? await _repositorio.BuscarMaximoAvulso(primeiro.CodCarrinho, primeiro.CodItemCarrinho)
                : null;

            var derivacoesPrimeiro = await CarregarDerivacoes(primeiro);

            // Vários itens: só edita junto quem tem a mesma grade; os incompatíveis são desmarcados (iOS: ICarrinho_TB_NaoEdicaoGrademultipla).
            if (_itens.Count > 1)
            {
                string gradePrimeiro = string.Join("|", derivacoesPrimeiro.Select(d => d.Descricao));
                var incompativeis = new List<ItemCommandResult>();
                foreach (var item in _itens.Skip(1))
                {
                    var derivacoes = await CarregarDerivacoes(item);
                    if (string.Join("|", derivacoes.Select(d => d.Descricao)) != gradePrimeiro)
                        incompativeis.Add(item);
                }

                if (incompativeis.Count > 0)
                {
                    foreach (var item in incompativeis)
                        item.ItemChecado = false;

                    await UserDialogs.Instance.AlertAsync(new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("EdicaoGradeMsgMultiplasGrades"), new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("GlobalAtencaoIOS"));
                    return false;
                }
            }

            if (derivacoesPrimeiro.Count == 0)
            {
                await UserDialogs.Instance.AlertAsync(new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("EdicaoGradeMsgGradeNaoEncontrada"), new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("GlobalAtencaoIOS"));
                return false;
            }

            Descricao = _itens.Count > 1
                ? "Produtos: " + string.Join(", ", _itens.Select(i => i.CodProduto))
                : primeiro.Descricao;
            ValorUnitario = primeiro.ValorUnitario.ToString("C2", PtBr);
            QtdCaixas = primeiro.QtdCaixa > 0 ? (int)primeiro.QtdCaixa : 1;

            // Tamanhos de corrugado do modelo (ex.: "Tamanhos: 6-9-10-12-15").
            string possiveis = await _repositorio.BuscarTamanhosPossiveis(primeiro.CodProduto);
            _tamanhosPossiveis = (possiveis ?? string.Empty).Split('|')
                .Select(t => int.TryParse(t, out int v) ? v : 0).Where(v => v > 0).OrderBy(v => v).ToList();
            if (_avulso)
                _tamanhosPossiveis.Clear();
            TamanhosVisivel = _tamanhosPossiveis.Count > 0;
            Tamanhos = "Tamanhos: " + string.Join("-", _tamanhosPossiveis);

            // Cliente estrangeiro: cabeçalho com o tamanho do país, como a linha EX da grade do carrinho.
            var tamanhosPais = await _repositorio.BuscarTamanhosPais(carrinho.CodPessoaCliente, derivacoesPrimeiro.Select(d => d.CodDerivacao));

            Linhas.Clear();
            foreach (var d in derivacoesPrimeiro)
            {
                // Avulso: só os tamanhos que a caixa tem.
                if (_avulso && !maximoAvulso.ContainsKey(d.CodDerivacao) && d.Qtd <= 0)
                    continue;

                string tamanhoPais = null;
                tamanhosPais?.TryGetValue(d.CodDerivacao, out tamanhoPais);
                var linha = new GradeItemLinha
                {
                    CodDerivacao = d.CodDerivacao,
                    Descricao = d.Descricao,
                    DescricaoExibicao = tamanhoPais ?? d.Descricao,
                    Qtd = (int)d.Qtd,
                    Maximo = _avulso ? (maximoAvulso.TryGetValue(d.CodDerivacao, out int max) ? max : 0) : (int?)null
                };
                linha.MaisCommand = new Command(() => Alterar(linha, +1));
                linha.MenosCommand = new Command(() => Alterar(linha, -1));
                Linhas.Add(linha);
            }
            RaisePropertyChanged(nameof(QtdTotal));

            return true;
        }

        private async Task<List<DerivacaoGradeResult>> CarregarDerivacoes(ItemCommandResult item)
        {
            return await _repositorio.BuscarDerivacoesEditaveis(item.CodCarrinho, item.CodItemCarrinho, item.CodGrade);
        }

        // tapAddItemGrade / tapSubItemGrade: "-" não passa de zero.
        private void Alterar(GradeItemLinha linha, int delta)
        {
            if (delta < 0 && linha.Qtd == 0)
                return;

            if (delta > 0 && linha.Maximo.HasValue && linha.Qtd + delta > linha.Maximo.Value)
            {
                UserDialogs.Instance.Toast($"Tamanho {linha.DescricaoExibicao}: máximo de {linha.Maximo} par(es) disponível(is).");
                return;
            }

            linha.Qtd += delta;
            RaisePropertyChanged(nameof(QtdTotal));
        }

        private async void Cancelar()
        {
            await PopupNavigation.Instance.PopAsync();
        }

        // Quantidades da grade editada levadas para cada item marcado pela descrição da numeração.
        private async Task<List<KeyValuePair<string, int>>> QuantidadesDoItem(ItemCommandResult item, Func<string, int> qtdPorDescricao)
        {
            var derivacoes = await CarregarDerivacoes(item);
            return derivacoes
                .Select(d => new KeyValuePair<string, int>(d.CodDerivacao, qtdPorDescricao(d.Descricao)))
                .ToList();
        }

        // enviaToEncaixotamento (ItemCarrinhoTableViewController, iOS): fecha a edição e abre o encaixotamento com a grade digitada.
        private async Task AbrirEncaixotamento()
        {
            var primeiro = _itens[0];
            string codModelo = await _repositorio.BuscarCodModelo(primeiro.CodProduto);

            var grades = new ObservableCollection<DerivacaoGradeResult>(Linhas.Select((l, i) => new DerivacaoGradeResult
            {
                Ordem = i,
                CodGrade = primeiro.CodGrade,
                CodDerivacao = l.CodDerivacao,
                CodModelo = codModelo,
                Descricao = l.DescricaoExibicao ?? l.Descricao,
                Qtd = l.Qtd
            }));

            // Descrição BR de cada coluna (a grade do encaixotamento mostra a do país para cliente estrangeiro).
            var descricoes = Linhas.Select(l => l.Descricao).ToList();

            await PopupNavigation.Instance.PopAsync();
            await PopupNavigation.Instance.PushAsync(
                await RgPopupUtility.GerarPopupEncaixotamentoAsync(grades, caixas => SalvarEncaixotamento(caixas, descricoes)));
        }

        // EncaixotamentoViewController -salvaPedido (_isEdicaoItemCarrinho, iOS): em cada item marcado a 1ª caixa substitui a
        // grade do item e as demais entram como itens novos no mesmo carrinho. Desvio: o iOS grava na 1ª caixa
        // qtdCaixa = tamanho do corrugado; aqui vai a quantidade de caixas da linha (o que as demais caixas também gravam).
        private async void SalvarEncaixotamento(ObservableCollection<CaixaResult> caixas, List<string> descricoes)
        {
            try
            {
                var linhas = caixas?.Where(c => c.Grades.Any()).ToList();
                if (linhas == null || linhas.Count == 0)
                    return;

                int qtdItensNovos = 0;
                var carrinhosNovos = new List<string>();

                foreach (var item in _itens)
                {
                    for (int i = 0; i < linhas.Count; i++)
                    {
                        var caixa = linhas[i];
                        int qtdCaixa = caixa.QtdCorrugados > 0 ? caixa.QtdCorrugados : 1;

                        var quantidades = await QuantidadesDoItem(item, descricao =>
                        {
                            int coluna = descricoes.IndexOf(descricao);
                            return coluna >= 0 && coluna < caixa.Grades.Count ? (int)caixa.Grades[coluna].Qtd : 0;
                        });

                        if (i == 0)
                        {
                            await _repositorio.SalvarGrade(item.CodCarrinho, item.CodItemCarrinho, quantidades, qtdCaixa);
                        }
                        else
                        {
                            await _repositorio.IncluirItemCaixa(item.CodCarrinho, item.CodItemCarrinho, quantidades, qtdCaixa);
                            qtdItensNovos++;
                            if (!carrinhosNovos.Contains(item.CodCarrinho))
                                carrinhosNovos.Add(item.CodCarrinho);
                        }
                    }
                }

                foreach (var codCarrinho in _itens.Select(i => i.CodCarrinho).Distinct())
                    await _repositorio.AtualizarTotaisCarrinho(codCarrinho);

                MessagingCenter.Send<object>(this, "LoadCarrinho");

                string mensagem;
                if (qtdItensNovos > 1)
                    mensagem = $"Foram incluído(s) {qtdItensNovos} item(s) nos respectivo(s) carrinho(s): {string.Join(", ", carrinhosNovos)}";
                else if (qtdItensNovos == 1)
                    mensagem = $"Item incluído no carrinho: {carrinhosNovos[0]}";
                else
                    mensagem = "Item atualizado com sucesso!";

                await UserDialogs.Instance.AlertAsync(mensagem, "Atendimento");
            }
            catch (Exception ex)
            {
                await UserDialogs.Instance.AlertAsync($"{ex.Message}", new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("GlobalErroIOS"));
            }
        }

        // aBtnSalvar
        private async void Salvar()
        {
            try
            {
                int qtdGrade = Linhas.Sum(l => l.Qtd);
                if (qtdGrade == 0)
                {
                    await UserDialogs.Instance.AlertAsync(new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("EdicaoGradeMsgInformeQtd"), new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("GlobalAtencaoIOS"));
                    return;
                }

                // aBtnSalvar (iOS): soma da grade fora dos tamanhos de corrugado do modelo abre o encaixotamento (sem olhar o
                // tipo de pedido). Modelo sem tamanhos cadastrados salva direto (no iOS abriria um encaixotamento sem corrugados).
                if (_tamanhosPossiveis.Count > 0 && !_tamanhosPossiveis.Contains(qtdGrade))
                {
                    await AbrirEncaixotamento();
                    return;
                }

                // Avulso: confere o saldo de novo (outro carrinho pode ter consumido a caixa enquanto a tela estava aberta).
                if (_avulso)
                {
                    var maximo = await _repositorio.BuscarMaximoAvulso(_itens[0].CodCarrinho, _itens[0].CodItemCarrinho);
                    foreach (var l in Linhas.Where(l => l.Qtd > 0))
                    {
                        int max = maximo.TryGetValue(l.CodDerivacao, out int m) ? m : 0;
                        if (l.Qtd > max)
                        {
                            await UserDialogs.Instance.AlertAsync($"Tamanho {l.DescricaoExibicao}: só há {max} par(es) disponível(is).", new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("GlobalAtencaoIOS"));
                            return;
                        }
                    }
                }

                foreach (var item in _itens)
                {
                    // Cada item recebe as quantidades pela descrição da numeração (mesma grade, códigos podem variar).
                    var derivacoes = await CarregarDerivacoes(item);
                    var quantidades = derivacoes
                        .Select(d => new KeyValuePair<string, int>(
                            d.CodDerivacao,
                            Linhas.FirstOrDefault(l => l.Descricao == d.Descricao)?.Qtd ?? 0))
                        .ToList();

                    await _repositorio.SalvarGrade(item.CodCarrinho, item.CodItemCarrinho, quantidades);
                }

                foreach (var codCarrinho in _itens.Select(i => i.CodCarrinho).Distinct())
                    await _repositorio.AtualizarTotaisCarrinho(codCarrinho);

                await UserDialogs.Instance.AlertAsync(new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("EdicaoGradeMsgSucesso"), new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("GlobalEdicaoIOS"));
                await PopupNavigation.Instance.PopAsync();
                MessagingCenter.Send<object>(this, "LoadCarrinho");
            }
            catch (Exception ex)
            {
                await UserDialogs.Instance.AlertAsync($"{new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("EdicaoGradeMsgProblema")}\n{new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("GlobalErroIOS")}: {ex.Message}", new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("GlobalAtencaoIOS"));
            }
        }
    }
}
