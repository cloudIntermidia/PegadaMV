using Acr.UserDialogs;
using CommonServiceLocator;
using Pegada.Core.Views.Carrinho;
using Rg.Plugins.Popup.Pages;
using MobiliVendas.Core;
using MobiliVendas.Core.Contracts;
using MobiliVendas.Core.Domain.Commands.Handlers;
using MobiliVendas.Core.Domain.Commands.Inputs;
using MobiliVendas.Core.Domain.Commands.Results;
using MobiliVendas.Core.Domain.Repositories;
using MobiliVendas.Core.Domain.StaticObject;
using MobiliVendas.Core.Infra.Repositories;
using MobiliVendas.Core.Services;
using MobiliVendas.Core.Services.Contracts;
using MobiliVendas.Core.Utils;
using MobiliVendas.Core.ViewModels;
using Plugin.Connectivity;
using Prism.Navigation;
using Prism.Services;
using Rg.Plugins.Popup.Services;
using Syncfusion.SfDataGrid.XForms;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Reflection;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Input;
using Xamarin.Forms;

namespace Pegada.Core.ViewModels
{
    public class CarrinhoPageViewModel : ViewModelBase, ICarrinhoPageViewModel
    {
        #region "Propriedades"

        private ObservableCollection<CarrinhoCommandResult> _pedidos;
        public ObservableCollection<CarrinhoCommandResult> Pedidos
        {
            get { return _pedidos; }
            set { SetProperty(ref _pedidos, value); }
        }

        private CarrinhoCommandResult _pedidoSelecionado;

        public CarrinhoCommandResult PedidoSelecionado
        {
            get { return _pedidoSelecionado; }
            set { SetProperty(ref _pedidoSelecionado, value); _itemTocado = false; LinhaItemDestacada = null; AtualizarAcoesItem(); }
        }


        // Linhas em cinza (SelectedItem das listas): acompanham o toque na linha e o último check marcado. Ficam separadas
        // de PedidoSelecionado/ItemSelecionado porque estes são preenchidos ao carregar, sem nenhuma linha ter sido escolhida.
        private CarrinhoCommandResult _linhaCarrinhoDestacada;
        public CarrinhoCommandResult LinhaCarrinhoDestacada
        {
            get { return _linhaCarrinhoDestacada; }
            set { SetProperty(ref _linhaCarrinhoDestacada, value); AtualizarAcoesCarrinho(); }
        }

        // longPressCarrinho (CarrinhoViewController, PegadaIOS): o menu só abre sobre um carrinho e as opções dependem
        // da situação e do tipo (PE não tem Copiar):
        //   1  → Copiar, Fechamento, Transmitir, Cancelar, Imprimir, Enviar por e-mail
        //   97 → Copiar, Atualizar (Transmitir), Imprimir, Enviar por e-mail
        //   99 → Copiar, Ver Crítica, Fechamento, Transmitir, Cancelar, Imprimir, Enviar por e-mail
        //   3  → Copiar, Transmitir, Imprimir, Enviar por e-mail
        // Aqui os botões ficam ocultos até tocar/marcar um carrinho, e os visíveis são encostados à direita (sem buracos).
        public bool MostraVerCritica { get; private set; }
        public bool MostraFechamento { get; private set; }
        public bool MostraTransmitir { get; private set; }
        public bool MostraCancelar { get; private set; }
        public bool MostraImprimir { get; private set; }
        public bool MostraEnviarEmail { get; private set; }
        public bool MostraCopiar { get; private set; }
        // Nunca nulo: o FlexButton quebra a tela com Text nulo.
        public string TextoTransmitir { get; private set; } = TextoTransmitirPadrao();

        private static string TextoTransmitirPadrao() =>
            new MobiliVendas.Core.Helpers.TranslateExtension { Text = "CarrinhoBtnTransmitir", PrimeiraMaiuscula = true }.ProvideValue(null) as string ?? "Transmitir";

        public int ColunaVerCritica { get; private set; }
        public int ColunaFechamento { get; private set; }
        public int ColunaTransmitir { get; private set; }
        public int ColunaCancelar { get; private set; }
        public int ColunaImprimir { get; private set; }
        public int ColunaEnviarEmail { get; private set; }
        public int ColunaCopiar { get; private set; }

        private const int TotalColunasAcoesCarrinho = 7;

        private void AtualizarAcoesCarrinho()
        {
            // O Load() roda fora da thread principal e limpa LinhaCarrinhoDestacada: mexer em Grid.Column/IsVisible
            // fora da UI thread trava a tela no iOS.
            if (Xamarin.Forms.Device.IsInvokeRequired)
            {
                Xamarin.Forms.Device.BeginInvokeOnMainThread(AtualizarAcoesCarrinho);
                return;
            }

            // Prioridade: carrinho marcado no check > linha tocada > único carrinho da tela.
            var marcados = Pedidos?.Where(x => x.CarrinhoChecado).ToList();
            var carrinho = (marcados != null && marcados.Count > 0)
                ? (marcados.Contains(LinhaCarrinhoDestacada) ? LinhaCarrinhoDestacada : marcados[0])
                : LinhaCarrinhoDestacada ?? (Pedidos?.Count == 1 ? Pedidos[0] : null);
            string situacao = carrinho?.CodSituacaoPedido;
            bool pe = carrinho != null && !carrinho.NaoEProntaEntrega;

            bool s1 = situacao == "1", s97 = situacao == "97", s99 = situacao == "99", s3 = situacao == "3";
            bool algum = s1 || s97 || s99 || s3;

            MostraCopiar = algum && !pe;
            MostraVerCritica = s99;
            MostraFechamento = s1 || s99;
            MostraTransmitir = algum;
            MostraCancelar = s1 || s99;
            MostraImprimir = algum;
            MostraEnviarEmail = algum;

            TextoTransmitir = s97 ? "Atualizar" : TextoTransmitirPadrao();

            // Ordem da tela (esquerda → direita); as colunas dos visíveis terminam na última coluna da grade.
            var ordem = new List<(bool visivel, Action<int> coluna)>
            {
                (MostraCopiar, c => ColunaCopiar = c),
                (MostraVerCritica, c => ColunaVerCritica = c),
                (MostraFechamento, c => ColunaFechamento = c),
                (MostraTransmitir, c => ColunaTransmitir = c),
                (MostraCancelar, c => ColunaCancelar = c),
                (MostraImprimir, c => ColunaImprimir = c),
                (MostraEnviarEmail, c => ColunaEnviarEmail = c),
            };
            int coluna = TotalColunasAcoesCarrinho - ordem.Count(x => x.visivel);
            foreach (var acao in ordem)
                acao.coluna(acao.visivel ? coluna++ : 0);

            foreach (var nome in new[] { nameof(MostraVerCritica), nameof(MostraFechamento), nameof(MostraTransmitir), nameof(MostraCancelar),
                                         nameof(MostraImprimir), nameof(MostraEnviarEmail), nameof(MostraCopiar), nameof(TextoTransmitir),
                                         nameof(ColunaVerCritica), nameof(ColunaFechamento), nameof(ColunaTransmitir), nameof(ColunaCancelar),
                                         nameof(ColunaImprimir), nameof(ColunaEnviarEmail), nameof(ColunaCopiar) })
                RaisePropertyChanged(nome);
        }

        private ItemCommandResult _linhaItemDestacada;
        public ItemCommandResult LinhaItemDestacada
        {
            get { return _linhaItemDestacada; }
            set { SetProperty(ref _linhaItemDestacada, value); }
        }

        // longPressItemCarrinho (ItemCarrinhoTableViewController, PegadaIOS): o menu só abre sobre um item e as opções
        // "Editar preço líquido", "Visualizar Desconto" e "Editar Loja" saem quando há mais de 1 item marcado
        // (exceto na Pronta Entrega). Aqui elas só aparecem depois de tocar/marcar um item que as libere.
        private bool _itemTocado;

        private bool _mostraAcoesItemUnico;
        public bool MostraAcoesItemUnico
        {
            get { return _mostraAcoesItemUnico; }
            set { SetProperty(ref _mostraAcoesItemUnico, value); }
        }

        private bool _mostraEditarPrecoItem;
        public bool MostraEditarPrecoItem
        {
            get { return _mostraEditarPrecoItem; }
            set { SetProperty(ref _mostraEditarPrecoItem, value); }
        }

        // Editar Loja vale para todos os itens marcados, então fica visível com qualquer quantidade marcada.
        private bool _mostraEditarLoja;
        public bool MostraEditarLoja
        {
            get { return _mostraEditarLoja; }
            set { SetProperty(ref _mostraEditarLoja, value); }
        }

        private void AtualizarAcoesItem()
        {
            var itens = PedidoSelecionado?.Itens;
            int qtdMarcados = itens?.Count(x => x.ItemChecado) ?? 0;
            bool temItem = qtdMarcados > 0 || (_itemTocado && !string.IsNullOrEmpty(ItemSelecionado?.CodProduto));
            bool prontaEntrega = PedidoSelecionado != null && !PedidoSelecionado.NaoEProntaEntrega;

            MostraAcoesItemUnico = temItem && (prontaEntrega || qtdMarcados <= 1);
            MostraEditarPrecoItem = MostraAcoesItemUnico && PedidoSelecionado.PermiteEditarPrecoItem;
            MostraEditarLoja = temItem;
            // Excluir em qualquer item; Editar/Desmembrar fora da Pronta Entrega — só depois de tocar/marcar um item.
            MostraAcoesItem = temItem;
            MostraEditarDesmembrarItem = temItem && !prontaEntrega;
            // Pronta Entrega: Editar só para item de Estoque Avulso (vendido por par); Desmembrar continua oculto.
            MostraEditarItemAvulso = false;
            if (temItem && prontaEntrega)
                _ = AtualizarEditarItemAvulso(PedidoSelecionado);
        }

        private bool _mostraEditarItemAvulso;
        public bool MostraEditarItemAvulso
        {
            get { return _mostraEditarItemAvulso; }
            set { SetProperty(ref _mostraEditarItemAvulso, value); RaisePropertyChanged(nameof(MostraEditarItem)); }
        }

        public bool MostraEditarItem => MostraEditarDesmembrarItem || MostraEditarItemAvulso;

        private async Task AtualizarEditarItemAvulso(CarrinhoCommandResult pedido)
        {
            try
            {
                var marcados = pedido?.Itens?.Where(x => x.ItemChecado).ToList() ?? new List<ItemCommandResult>();
                var item = marcados.Count == 1 ? marcados[0] : (marcados.Count == 0 && _itemTocado ? ItemSelecionado : null);
                if (item == null)
                    return;
                var repositorio = ServiceLocator.Current.GetInstance<Pegada.Core.Repositories.EdicaoGradeItemRepository>();
                bool avulso = await repositorio.ItemEhAvulso(item.CodCarrinho, item.CodItemCarrinho);
                if (ReferenceEquals(pedido, PedidoSelecionado))
                    MostraEditarItemAvulso = avulso;
            }
            catch
            {
                MostraEditarItemAvulso = false;
            }
        }

        private bool _mostraAcoesItem;
        public bool MostraAcoesItem
        {
            get { return _mostraAcoesItem; }
            set { SetProperty(ref _mostraAcoesItem, value); }
        }

        private bool _mostraEditarDesmembrarItem;
        public bool MostraEditarDesmembrarItem
        {
            get { return _mostraEditarDesmembrarItem; }
            set { SetProperty(ref _mostraEditarDesmembrarItem, value); RaisePropertyChanged(nameof(MostraEditarItem)); }
        }

        private ItemCommandResult _itemSelecionado;
        public ItemCommandResult ItemSelecionado
        {
            get { return _itemSelecionado; }
            set
            {
                SetProperty(ref _itemSelecionado, value);
                RaisePropertyChanged(nameof(GradeEstrangeira));
                RaisePropertyChanged(nameof(GradesBR));
                CarregarFotoItem(value);
            }
        }

        // O Load traz os itens sem foto (GetCarrinhosSemFoto): a foto do item é buscada quando ele é selecionado.
        private async void CarregarFotoItem(ItemCommandResult item)
        {
            if (item == null || item.Imagem != null || string.IsNullOrEmpty(item.CodProduto))
                return;
            if (!(_carrinhoRepository is Pegada.Core.Repositories.CarrinhoRepository repositorio))
                return;
            try
            {
                await repositorio.PreencherFotosItens(new[] { item });
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"CarrinhoPage foto do item: {ex.Message}");
            }
        }

        // Impressão (PDF com foto) usa os carrinhos da tela: completa as fotos que ainda não foram buscadas.
        private async Task PreencherFotosCarrinhos(IEnumerable<CarrinhoCommandResult> carrinhos)
        {
            if (_carrinhoRepository is Pegada.Core.Repositories.CarrinhoRepository repositorio)
                await repositorio.PreencherFotosItens(carrinhos.Where(c => c.Itens != null).SelectMany(c => c.Itens).ToList());
        }

        // Cliente de outro país: grade com a linha BR (original) em cima da linha EX, como no PegadaIOS.
        public bool GradeEstrangeira => ItemSelecionado?.Grades?.Any(g => !string.IsNullOrEmpty(g.DescricaoOriginal)) == true;

        // Fonte da linha BR. A linha não usa IsVisible: o Load passa por um item vazio (GradeEstrangeira false -> true)
        // e, no iOS, o StackLayout que volta a ficar visível com os filhos recriados enquanto oculto não é medido de novo
        // (a linha BR ficava vazia depois de salvar a "Alteração de Grade"). Lista vazia = linha sem tamanho, como cliente BR.
        public System.Collections.IEnumerable GradesBR => GradeEstrangeira ? ItemSelecionado.Grades : null;

        private bool _todosItensChecados;
        public bool TodosItensChecados
        {
            get { return _todosItensChecados; }
            set { SetProperty(ref _todosItensChecados, value); }
        }

        private bool _isLoading;
        public bool IsLoading
        {
            get { return _isLoading; }
            set { SetProperty(ref _isLoading, value); }
        }

        private bool _todosCarrinhosChecados;
        public bool TodosCarrinhosChecados
        {
            get { return _todosCarrinhosChecados; }
            set { SetProperty(ref _todosCarrinhosChecados, value); }
        }

        public Command<object> ItemTappedCommand { get; set; }
        public Command<object> PedidoTappedCommand { get; set; }

        public Command MarcarCarrinhosCommand { get; set; }
        public Command MarcarItensCommand { get; set; }

        public ICommand ExcluirItemCommand { get; set; }
        public ICommand EditarItemCommand { get; set; }
        public ICommand DesmembrarItemCommand { get; set; }
        public ICommand MarcarItemCommand { get; set; }
        // Demais opções do menu do item (didSelectItemCarrinhoMenuOption, ItemCarrinhoTableViewController do PegadaIOS).
        public ICommand EditarPrecoItemCommand { get; set; }
        public ICommand VisualizarDescontoItemCommand { get; set; }
        public ICommand EditarLojaItemCommand { get; set; }

        public ICommand CopiarCommand { get; set; }
        public ICommand BloquearCommand { get; set; }
        public ICommand EditarCommand { get; set; }
        public ICommand ImportPlanilhaCommand { get; set; }
        public ICommand TransmitirCommand { get; set; }
        public ICommand CancelarCommand { get; set; }
        public ICommand ImprimirCommand { get; set; }
        public ICommand EnviarEmailCommand { get; set; }
        // Ícone sem_grade na coluna Qtd (btnSemGradeTapped, CarrinhoTableViewCell do PegadaIOS).
        public ICommand AvisoSemGradeCommand { get; set; }
        public ICommand VerCriticaCommand { get; set; }
        public ICommand MarcarCarrinhoCommand { get; set; }
        public ICommand TrocarClienteCommand { get; set; }
        public ICommand AgruparCommand { get; set; }
        private readonly IKitRepository _kitRepository;
        private readonly ICarrinhoRepository _carrinhoRepository;
        private readonly IClienteRepository _clienteRepository;
        private readonly IAtendimentoRepository _atendimentoRepository;
        private readonly CarrinhoCommandHandler _carrinhoHandler;
        private readonly ICondicaoPagamentoRepository _condicaoPagamentoRepository;
        private readonly IParametroSincronizacaoRepository _parametroSincronizacaRepository;
        private readonly IParametroRepository _parametroRepository;
        private readonly IPrintService _printService;
        private readonly IProdutoRepository _produtoRepository;
        private readonly IFotoRepository _fotoRepository;
        private readonly IModeloRepository _modeloRepository;
        private readonly ICoeficienteRepository _coeficienteRepository;
        private readonly INivelRepository _nivelRepository;
        private readonly IPoliticaComercialRepository _politicaComercialRepository;
        private readonly ISemanaRepository _semanaRepository;
        
        private DataBaseRepository _dataBaseRepository;
        #endregion

        #region "Ctor"
        public CarrinhoPageViewModel(INavigationService navigationService, IPageDialogService dialogService,
                                        IAtendimentoRepository atendimentoRepository, ICarrinhoRepository carrinhoRepository,
                                        CarrinhoCommandHandler carrinhoHandler, ICondicaoPagamentoRepository condicaoPagamento,
                                        IParametroSincronizacaoRepository parametroSincronizacaRepository, IParametroRepository parametroRepository,
                                        IPrintService printService, IFotoRepository fotoRepository, ISemanaRepository semanaRepository,
                                        IClienteRepository clienteRepository, IProdutoRepository produtoRepository, IKitRepository kitRepository, IModeloRepository modeloRepository
            , ICoeficienteRepository coeficienteRepository, INivelRepository nivelRepository, IPoliticaComercialRepository politicaComercialRepository, DataBaseRepository dataBaseRepository)
            : base(navigationService, dialogService)
        {
            _fotoRepository = fotoRepository;
            _carrinhoRepository = carrinhoRepository;
            _condicaoPagamentoRepository = condicaoPagamento;
            _carrinhoHandler = carrinhoHandler;
            _atendimentoRepository = atendimentoRepository;
            _parametroSincronizacaRepository = parametroSincronizacaRepository;
            _parametroRepository = parametroRepository;
            _printService = printService;
            _clienteRepository = clienteRepository;
            _produtoRepository = produtoRepository;
            _kitRepository = kitRepository;
            _modeloRepository = modeloRepository;
            _coeficienteRepository = coeficienteRepository;
            _nivelRepository = nivelRepository;
            _politicaComercialRepository = politicaComercialRepository;
            _dataBaseRepository = dataBaseRepository;
            _semanaRepository = semanaRepository;

            PedidoTappedCommand = new Command<object>(PedidoTapped);
            //CopiarCommand = new Command<CarrinhoCommandResult>(Copiar);
            CopiarCommand = new Command<CarrinhoCommandResult>(async obj => await Copiar(obj));
            EditarCommand = new Command<CarrinhoCommandResult>(Editar);
            ImportPlanilhaCommand = new Command<CarrinhoCommandResult>(ImportarPlanilha);
            TransmitirCommand = new Command<CarrinhoCommandResult>(
                async obj => await Transmitir(obj)
            );
            CancelarCommand = new Command(Cancelar);
            ImprimirCommand = new Command<CarrinhoCommandResult>(Imprimir);
            EnviarEmailCommand = new Command(EnviarEmail);
            AvisoSemGradeCommand = new Command(async () => await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgPossuiProdutosSemGrade"), T("GlobalTituloAtencao")));
            VerCriticaCommand = new Command(async () => await VerCritica());
            MarcarCarrinhoCommand = new Command<CarrinhoCommandResult>(MarcarCarrinho);
            TrocarClienteCommand = new Command(TrocarClienteDoCarrinho);
            BloquearCommand = new Command(Bloquear);
            AgruparCommand = new Command(Agrupar);

            ItemTappedCommand = new Command<object>(ItemTapped);
            ExcluirItemCommand = new Command<ItemCommandResult>(async (obj) => await ExcluirItem(obj));
            EditarItemCommand = new Command<ItemCommandResult>(EditarItem);
            DesmembrarItemCommand = new Command<ItemCommandResult>(DesmembrarItem);
            MarcarItemCommand = new Command<ItemCommandResult>(MarcarItem);
            EditarPrecoItemCommand = new Command(async () => await EditarPrecoItem());
            VisualizarDescontoItemCommand = new Command(async () => await VisualizarDescontoItem());
            EditarLojaItemCommand = new Command(async () => await EditarLojaItem());

            MarcarCarrinhosCommand = new Command(MarcarCarrinhos);
            MarcarItensCommand = new Command(MarcarItens);
            Pedidos = new ObservableCollection<CarrinhoCommandResult>();

            MessagingCenter.Subscribe<object>(this, "ClienteSelecionado", CopiarCarrinho, null);
            MessagingCenter.Subscribe<object>(this, "AtendimentoFoiAlterado", TrocarAtendimento, null);
            MessagingCenter.Subscribe<object>(this, "LoadCarrinho", Load, null);
            MessagingCenter.Subscribe<ICarrinhoFechamentoViewModel, CarrinhoFechamentoCommandResult>(this, "CarrinhoAlterado", ModificarCarrinhoAlterado);
            MessagingCenter.Subscribe<ICarrinhoImpressaoViewModel, string>(this, "ExibirImpressao", ExibirImpressao);
        }

        ~CarrinhoPageViewModel()
        {
            MessagingCenter.Unsubscribe<ICarrinhoImpressaoViewModel, string>(this, "ExibirImpressao");
            MessagingCenter.Unsubscribe<object>(this, "LoadCarrinho");
            MessagingCenter.Unsubscribe<object>(this, "ClienteSelecionado");
            MessagingCenter.Unsubscribe<object>(this, "CarrinhoAlterado");
            MessagingCenter.Unsubscribe<object>(this, "AtendimentoFoiAlterado");
        }
        #endregion

        #region "Metodos"
        private async void Bloquear()
        {
            if (!Pedidos.Any(x => x.CarrinhoChecado))
            {
                await UserDialogs.Instance.AlertAsync(T("CarrinhoPageVMMessageSelecionarUmPedidoBloquear"), AppName, "OK");
                return;
            }

            var confirm = await UserDialogs.Instance.ConfirmAsync(T("CarrinhoPageVMMessageDesejaRealmenteBloquear"), T("GlobalTituloAtencao"), T("PegCadClienteBtnSim"), T("PegCadClienteBtnNao"));
            if (!confirm)
            {
                return;
            }

            var list = Pedidos.Where(x => x.CarrinhoChecado).ToList();
            await _carrinhoRepository.BloquearCarrinhos(list);

            await UserDialogs.Instance.AlertAsync(T("CarrinhoPageVMMessagePedidosForamAlteradosSucesso"), AppName, "OK");
            await Load();
        }

        private void MarcarCarrinhos()
        {
            if (Pedidos?.Count > 0)
            {
                TodosCarrinhosChecados = !TodosCarrinhosChecados;
                foreach (var pedido in Pedidos)
                    pedido.CarrinhoChecado = TodosCarrinhosChecados;
            }
            AtualizarAcoesCarrinho();
        }

        private void MarcarItens()
        {
            if (PedidoSelecionado != null)
            {
                TodosItensChecados = !TodosItensChecados;
                foreach (var item in PedidoSelecionado.Itens)
                    item.ItemChecado = TodosItensChecados;
            }
            AtualizarAcoesItem();
        }

        private void MarcarCarrinho(CarrinhoCommandResult obj)
        {
            obj.CarrinhoChecado = !obj.CarrinhoChecado;
            if (!obj.CarrinhoChecado) { AtualizarAcoesCarrinho(); return; }

            // Marcar equivale a selecionar a linha: fica cinza e os itens abaixo passam a ser os dela.
            LinhaCarrinhoDestacada = obj;
            if (PedidoSelecionado != obj)
            {
                PedidoSelecionado = obj;
                ItemSelecionado = PedidoSelecionado.Itens.FirstOrDefault();
            }
        }

        private async void DesmembrarItem(ItemCommandResult obj)
        {
            try
            {
                if (!PedidoSelecionado.Itens.Any(x => x.ItemChecado))
                {
                    await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgItemParaDesmembrar"), T("GlobalTituloAtencao"), "OK");
                    return;
                }

                if (!PedidoSelecionado.Itens.Any(x => !x.ItemChecado))
                {
                    await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgNaoPodeDesmembrarTodos"), T("GlobalTituloAtencao"), "OK");
                    return;
                }

                var itensFuturo = PedidoSelecionado.Itens.Where(x => x.ItemChecado && x.CodDeposito != "IMEDIATO").ToList();

                if (itensFuturo.Count > 0)
                {
                    await DesmembraEF();
                }
                else
                {
                    await DesmembraPE();
                }

            }
            catch (Exception ex)
            {
                await UserDialogs.Instance.AlertAsync(ex.Message, AppName);
            }
        }

        // gradesForItemCarrinho (ItemCarrinhoTableViewController, PegadaIOS): cada item leva a própria grade, com o código da
        // derivação gravado no banco. A consulta da tela (PRO_GRADE_ITEM_CARRINHO_GET) devolve em CodDerivacao a descrição do
        // tamanho ("37" em vez do código 5): gravada assim, a grade do carrinho novo não aparecia e a da origem não era zerada.
        // Trabalha em cópias para a grade da tela não mudar se o desmembramento falhar.
        private async Task<List<ItemCommandResult>> ItensParaDesmembrar()
        {
            var itens = new List<ItemCommandResult>();
            foreach (var item in PedidoSelecionado.Itens.Where(x => x.ItemChecado))
            {
                var copia = (ItemCommandResult)item.Clone();
                var grades = new ObservableCollection<DerivacaoGradeResult>();
                foreach (var grade in item.Grades)
                {
                    var codDerivacao = await _dataBaseRepository.GetString("TBT_GRADE_ITEM_CARRINHO", "CodDerivacao",
                        $"CodCarrinho = '{item.CodCarrinho}' AND CodItemCarrinho = {(int)item.CodItemCarrinho} AND CodGradeItemCarrinho = {(int)grade.CodGradeItemCarrinho}");
                    if (string.IsNullOrEmpty(codDerivacao))
                        throw new Exception($"{T("CarrinhoPageVMMenssageErroAoDesmembrar")} {item.CodProduto}");

                    var gradeCopia = grade.Copiar();
                    gradeCopia.CodDerivacao = codDerivacao;
                    grades.Add(gradeCopia);
                }
                copia.Grades = grades;
                itens.Add(copia);
            }
            return itens;
        }

        // addCarrinho:...andCarrinhoOrigem: (Atendimento.m, PegadaIOS): o carrinho novo do desmembramento nasce com a condição
        // de pagamento, a tabela e o faturamento antecipado/parcial do carrinho de origem (o que foi gravado no Fechamento),
        // não com os do atendimento. Depois recalcula os valores (o % financeiro depende da condição) e reconta o badge do
        // Carrinho, que não mudava com o carrinho novo.
        private async Task FinalizarDesmembramento(object retorno, string codCarrinhoDestino, string codCarrinhoOrigem)
        {
            var codCarrinhoNovo = string.IsNullOrEmpty(codCarrinhoDestino) ? (retorno as HandlerResult)?.Result : null;
            if (!string.IsNullOrEmpty(codCarrinhoNovo) && !string.IsNullOrEmpty(codCarrinhoOrigem))
            {
                await _dataBaseRepository.ExecutaUpdateWithScript($@"
                    UPDATE TBT_CARRINHO SET
                        CodCondicaoPagamento = (SELECT O.CodCondicaoPagamento FROM TBT_CARRINHO O WHERE O.CodCarrinho = '{codCarrinhoOrigem}'),
                        CodTabelaPreco = (SELECT O.CodTabelaPreco FROM TBT_CARRINHO O WHERE O.CodCarrinho = '{codCarrinhoOrigem}'),
                        AceitaFaturamentoAntecipado = (SELECT O.AceitaFaturamentoAntecipado FROM TBT_CARRINHO O WHERE O.CodCarrinho = '{codCarrinhoOrigem}'),
                        AceitaFaturamentoParcial = (SELECT O.AceitaFaturamentoParcial FROM TBT_CARRINHO O WHERE O.CodCarrinho = '{codCarrinhoOrigem}')
                    WHERE CodCarrinho = '{codCarrinhoNovo}'");
                await _carrinhoRepository.AtualizaQtdCarrinho(codCarrinhoNovo);
            }

            if (Session.ATENDIMENTO_ATUAL != null)
            {
                var carrinhosAbertos = await _atendimentoRepository.BuscarCarrinhosAbertos(Session.ATENDIMENTO_ATUAL.CodAtendimento);
                Session.QtdCar = carrinhosAbertos?.Count ?? 0;
            }
        }

        private async Task DesmembraPE()
        {

            string DiasEntregaInicio = await _parametroRepository.BuscarValorParametro("DIASENTREGAINI");
            if (string.IsNullOrEmpty(DiasEntregaInicio))
            {
                DiasEntregaInicio = "-30 day";
            }

            string DiasEntregaFim = await _parametroRepository.BuscarValorParametro("DIASENTREGAFIM");
            if (string.IsNullOrEmpty(DiasEntregaFim))
            {
                DiasEntregaFim = "+30 day";
            }

            string opcaoSelecionada = string.Empty;
            var quebrarCommand = new QuebrarPedidoCommand(
                        Session.ATENDIMENTO_ATUAL.CodAtendimento,
                        Session.ATENDIMENTO_ATUAL.CodPessoaCliente,
                        Session.ATENDIMENTO_ATUAL.CodPessoaRepresentante,
                        Session.ATENDIMENTO_ATUAL.CodPessoaRepresentante,//preposto
                        null,
                        Session.ATENDIMENTO_ATUAL.CodTabelaPreco,
                        null,
                        null,
                        null
                        );

            var carrinhos = await _atendimentoRepository.BuscarCarrinhosParaDesmembrar(quebrarCommand);
            if (carrinhos?.Count > 1)
            {
                carrinhos.Remove(PedidoSelecionado.CodCarrinho);
                carrinhos.Insert(0, new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("CarrinhoDesmembrarNovoCarrinho"));
                opcaoSelecionada = await UserDialogs.Instance.ActionSheetAsync(AppName, new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("CarrinhoBtnCancelar"), null, null, carrinhos.ToArray());
            }

            if (opcaoSelecionada == new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("CarrinhoBtnCancelar"))
                return;
            else
            {
                var itens = await ItensParaDesmembrar();

                DesmembrarCarrinhoCommand command = new DesmembrarCarrinhoCommand(
                    string.IsNullOrEmpty(opcaoSelecionada) || opcaoSelecionada == new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("CarrinhoDesmembrarNovoCarrinho") ? string.Empty : opcaoSelecionada,
                    Session.USUARIO_LOGADO,
                    Session.ATENDIMENTO_ATUAL,
                    itens,
                    PedidoSelecionado,
                    "1");

                var retorno = await _carrinhoHandler.Handle(command);
                if (
                    retorno is CarrinhoCommandResult    // Retorno de criação de carrinho novo
                    || (retorno is HandlerResult && ((HandlerResult)retorno).Sucesso) // Retorno de inserção em carrinho existente
                    )
                {
                    itens.ForEach(x => x.Grades.ToList().ForEach(o => o.Qtd = 0));
                    AtualizarCarrinhoCommand excluirCommand =
                        new AtualizarCarrinhoCommand(
                                PedidoSelecionado.CodCarrinho,
                                Session.USUARIO_LOGADO,
                                Session.ATENDIMENTO_ATUAL,
                                itens);

                    var result = await _carrinhoHandler.Handle(excluirCommand) as HandlerResult;
                    if (result.Sucesso)
                    {
                        await FinalizarDesmembramento(retorno, command.CodCarrinho, PedidoSelecionado.CodCarrinho);
                        await UserDialogs.Instance.AlertAsync(T("CarrinhoPageVMMessageDesmembramentoSucesso"), AppName, "OK");
                        await Load();
                    }
                    else
                    {
                        string message = string.Join("\n", result.ListaErros);
                        await UserDialogs.Instance.AlertAsync($"{T("CarrinhoPageVMMenssageErroAoDesmembrar")} \n{message}", AppName, "OK");
                    }
                }
            }
        }

        private async Task DesmembraEF()
        {

            string DiasAgrupoInicio = await _parametroRepository.BuscarValorParametro("DIASAGRUPAINI");
            if (string.IsNullOrEmpty(DiasAgrupoInicio))
            {
                DiasAgrupoInicio = "-30 day";
            }

            string DiasAgrupaFim = await _parametroRepository.BuscarValorParametro("DIASAGRUPAFIM");
            if (string.IsNullOrEmpty(DiasAgrupaFim))
            {
                DiasAgrupaFim = "+30 day";
            }

            string opcaoSelecionada = string.Empty;
            var quebrarCommand = new QuebrarPedidoCommand(
                        Session.ATENDIMENTO_ATUAL.CodAtendimento,
                        Session.ATENDIMENTO_ATUAL.CodPessoaCliente,
                        Session.ATENDIMENTO_ATUAL.CodPessoaRepresentante,
                        Session.ATENDIMENTO_ATUAL.CodPessoaRepresentante,//preposto
                        null,
                        Session.ATENDIMENTO_ATUAL.CodTabelaPreco,
                        null,
                        null,
                        null
                        );

            var carrinhos = await _atendimentoRepository.BuscarCarrinhosParaDesmembrar(quebrarCommand);
            if (carrinhos?.Count > 1)
            {
                carrinhos.Remove(PedidoSelecionado.CodCarrinho);
                carrinhos.Insert(0, new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("CarrinhoDesmembrarNovoCarrinho"));
                opcaoSelecionada = await UserDialogs.Instance.ActionSheetAsync(AppName, new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("CarrinhoBtnCancelar"), null, null, carrinhos.ToArray());
            }

            if (opcaoSelecionada == new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("CarrinhoBtnCancelar"))
                return;
            else
            {
                var itens = await ItensParaDesmembrar();

                DesmembrarCarrinhoCommand command = new DesmembrarCarrinhoCommand(
                    string.IsNullOrEmpty(opcaoSelecionada) || opcaoSelecionada == new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("CarrinhoDesmembrarNovoCarrinho") ? string.Empty : opcaoSelecionada,
                    Session.USUARIO_LOGADO,
                    Session.ATENDIMENTO_ATUAL,
                    itens,
                    PedidoSelecionado,
                    "2");

                var retorno = await _carrinhoHandler.Handle(command);
                if (
                    retorno is CarrinhoCommandResult    // Retorno de criação de carrinho novo
                    || (retorno is HandlerResult && ((HandlerResult)retorno).Sucesso) // Retorno de inserção em carrinho existente
                    )
                {
                    itens.ForEach(x => x.Grades.ToList().ForEach(o => o.Qtd = 0));
                    AtualizarCarrinhoCommand excluirCommand =
                        new AtualizarCarrinhoCommand(
                                PedidoSelecionado.CodCarrinho,
                                Session.USUARIO_LOGADO,
                                Session.ATENDIMENTO_ATUAL,
                                itens);

                    var result = await _carrinhoHandler.Handle(excluirCommand) as HandlerResult;
                    if (result.Sucesso)
                    {
                        await FinalizarDesmembramento(retorno, command.CodCarrinho, PedidoSelecionado.CodCarrinho);
                        await UserDialogs.Instance.AlertAsync(T("CarrinhoPageVMMessageDesmembramentoSucesso"), AppName, "OK");
                        await Load();
                    }
                    else
                    {
                        string message = string.Join("\n", result.ListaErros);
                        await UserDialogs.Instance.AlertAsync($"{T("CarrinhoPageVMMenssageErroAoDesmembrar")} \n{message}", AppName, "OK");
                    }
                }
            }
        }

        private async void EditarItem(ItemCommandResult obj)
        {
            try {
                 if (PedidoSelecionado != null) {

                    var itens = PedidoSelecionado.Itens.Where(x => x.ItemChecado).ToList();

                    if (itens.Count == 0)
                    {
                        await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgMarqueItemEdicao"), AppName);
                        return;
                    }

                    ItemSelecionado = itens[0];

                    // PegadaIOS (EdicaoGradeItemCarrinho): itens comuns editam a grade pela tela "Alteração de Grade";
                    // kit e pedido mãe seguem o fluxo anterior.
                    if (itens.All(x => x.CodKit == null && x.PedidoMae == null))
                    {
                        var edicaoGrade = ServiceLocator.Current.GetInstance<EdicaoGradeItemViewModel>();
                        if (await edicaoGrade.Init(PedidoSelecionado, itens))
                        {
                            await PopupNavigation.Instance.PushAsync(new PopupPage { Content = new EdicaoGradeItemView { BindingContext = edicaoGrade } });
                        }
                        return;
                    }

                    if (itens.Count == 1)
                    {
                        if (ItemSelecionado.CodKit != null && ItemSelecionado.PedidoMae == null)
                        {
                            var filtros = new BuscarKitCommand
                            {
                                CodKit = ItemSelecionado.CodKit,
                                CodTabelaPreco = Session.ATENDIMENTO_ATUAL == null ? ItemSelecionado.CodTabelaPreco : Session.ATENDIMENTO_ATUAL?.CodTabelaPreco
                            };
                            var kits = await _kitRepository.BuscarKits(filtros);
                            var estoques = await _produtoRepository.BuscarEstoques(new BuscarEstoquesCommand() { CodProduto = ItemSelecionado.CodKit, CodDeposito = null });
                            if (estoques.Count == 0) {
                                throw new Exception(string.Format(T("CarrinhoMsgProdutoSemEstoque"), ItemSelecionado.CodKit));
                            }
                            ItemSelecionado.QtdTotal = ItemSelecionado.QtdTotal / kits.Where(x => x.CodProduto == ItemSelecionado.CodProduto).FirstOrDefault().Qtd;
                            ItemSelecionado.Grades.FirstOrDefault().Qtd = (int)ItemSelecionado.QtdTotal;
                            ItemSelecionado.QtdNaCaixa = kits.Where(x => x.CodProduto == ItemSelecionado.CodProduto).FirstOrDefault().Qtd;
                            ItemSelecionado.CodModelo = kits.FirstOrDefault().CodKit;
                            ItemSelecionado.CodProduto = kits.FirstOrDefault().CodKit;
                            ItemSelecionado.Descricao = kits.FirstOrDefault().Descricao;
                            ItemSelecionado.ItemEKit = 1;
                            ItemSelecionado.QtdEstoque = estoques.FirstOrDefault().QtdEstoque;
                            ItemSelecionado.PrecoCusto = kits.Sum(x => x.Valor);
                            ItemSelecionado.Grades.FirstOrDefault().Estoque = estoques.FirstOrDefault().QtdEstoque;
                        }

                        if (ItemSelecionado.PedidoMae != null)
                        {
                            if (!CrossConnectivity.Current.IsConnected)
                            {
                                await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgSemInternetPedidoMae"), AppName, "OK");
                                return;
                            }
                        }

                        await PopupNavigation.Instance.PushAsync(RgPopupUtility.GerarPopupEdicaoItem(ItemSelecionado));
                    }
                    else
                    {
                        if (ItemSelecionado.CodKit != null)
                        {

                            if (ItemSelecionado.CodKit != null && ItemSelecionado.PedidoMae == null)
                            {
                                var filtros = new BuscarKitCommand
                                {
                                    CodKit = ItemSelecionado.CodKit,
                                    CodTabelaPreco = Session.ATENDIMENTO_ATUAL == null ? ItemSelecionado.CodTabelaPreco : Session.ATENDIMENTO_ATUAL?.CodTabelaPreco
                                };
                                var kits = await _kitRepository.BuscarKits(filtros);
                                decimal qtdNoKit = 1;
                                if (kits.Count > 0)
                                {
                                    qtdNoKit = kits.Where(x => x.CodProduto == ItemSelecionado.CodProduto).FirstOrDefault().Qtd;
                                }
                                var estoques = await _produtoRepository.BuscarEstoques(new BuscarEstoquesCommand() { CodProduto = ItemSelecionado.CodKit, CodDeposito = ItemSelecionado.CodDeposito });
                                if (estoques.Count == 0)
                                {
                                    throw new Exception(string.Format(T("CarrinhoMsgProdutoSemEstoque"), ItemSelecionado.CodKit));
                                }

                                ItemSelecionado.QtdTotal = ItemSelecionado.QtdTotal / qtdNoKit;
                                ItemSelecionado.Grades.FirstOrDefault().Qtd = (int)ItemSelecionado.QtdTotal;
                                ItemSelecionado.QtdNaCaixa = qtdNoKit;
                                ItemSelecionado.CodModelo = kits.FirstOrDefault().CodKit;
                                ItemSelecionado.CodProduto = kits.FirstOrDefault().CodKit;
                                ItemSelecionado.Descricao = kits.FirstOrDefault().Descricao;
                                ItemSelecionado.ItemEKit = 1;
                                ItemSelecionado.QtdEstoque = estoques.Count > 0 ? estoques.FirstOrDefault().QtdEstoque : 0;
                                ItemSelecionado.PrecoCusto = kits.Sum(x => x.Valor);
                                ItemSelecionado.Grades.FirstOrDefault().Estoque = estoques.Count > 0 ? estoques.FirstOrDefault().QtdEstoque : 0;
                            }

                            if (ItemSelecionado.PedidoMae != null)
                            {
                                if (!CrossConnectivity.Current.IsConnected)
                                {
                                    await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgSemInternetPedidoMae"), AppName, "OK");
                                    return;
                                }
                            }

                            await PopupNavigation.Instance.PushAsync(RgPopupUtility.GerarPopupEdicaoItem(ItemSelecionado));

                        }
                        else
                        {
                            await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgMarqueSomenteUmItemEdicao"), AppName);
                        }
                    }
                }
            }
            catch (Exception ex) {
                await UserDialogs.Instance.AlertAsync(ex.Message, AppName);
            }
        }

        private async Task ExcluirItem(ItemCommandResult obj)
        {
            try
            {
                if (!PedidoSelecionado.Itens.Any(x => x.ItemChecado))
                {
                    await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgSelecioneItemExcluir"), AppName, "OK");
                    return;
                }

                string messageKits = string.Empty;
                string strProdKits = string.Empty;
                List<string> lstProdutosDoKit = null;
                var resp = await UserDialogs.Instance.ConfirmAsync(T("CarrinhoMsgConfirmaExcluirItens"), T("GlobalTituloAtencao"), T("PegCadClienteBtnSim"), T("PegCadClienteBtnNao"));
                if (resp)
                {
                    var itensMarcados = PedidoSelecionado.Itens.Where(x => x.ItemChecado).ToList();
                    foreach (var item in itensMarcados)
                    {
                        if (item.CodKit != null)
                        {
                            if (PedidoSelecionado.Itens.Any(x => x.CodKit == item.CodKit && x.CodDeposito == item.CodDeposito && !x.ItemChecado))
                            {
                                lstProdutosDoKit = PedidoSelecionado.Itens.Where(x => x.CodKit == item.CodKit && x.CodDeposito == item.CodDeposito && !x.ItemChecado).Select(x => x.CodProduto).ToList();
                                strProdKits = string.Join(",", lstProdutosDoKit);
                                messageKits += string.Format(T("CarrinhoMsgKitItemNaoMarcado"), strProdKits, item.CodKit, item.CodProduto) + "\n";
                            }
                        }
                    }

                    if (!string.IsNullOrEmpty(messageKits))
                    {
                        var confirm = await UserDialogs.Instance.ConfirmAsync($"{messageKits}. {T("CarrinhoMsgConfirmaExclusaoKit")}", AppName, T("PegCadClienteBtnSim"), T("PegCadClienteBtnNao"));
                        if (!confirm)
                        {
                            return;
                        }

                        foreach (var item in PedidoSelecionado.Itens)
                        {
                            if (itensMarcados.Any(x => x.CodKit == item.CodKit && x.CodDeposito == item.CodDeposito) && !item.ItemChecado)
                            {
                                item.ItemChecado = true;
                            }
                        }
                        itensMarcados = PedidoSelecionado.Itens.Where(x => x.ItemChecado).ToList();
                    }

                    itensMarcados.ForEach(x => x.QtdTotal = 0);
                    itensMarcados.ForEach(x => x.Grades = PedidoSelecionado.Itens.Where(o => o.CodProduto == x.CodProduto).FirstOrDefault().Grades);
                    itensMarcados.ForEach(x => x.Grades.ToList().ForEach(o => o.Qtd = 0));

                    if (!PedidoSelecionado.Itens.Any(x => !x.ItemChecado))
                    {
                        await UserDialogs.Instance.AlertAsync(T("CarrinhoPageVMMessageExcluirTodosItensCarrinho"), AppName, "OK");
                        return;
                    }

                    AtualizarCarrinhoCommand command =
                        new AtualizarCarrinhoCommand(
                                PedidoSelecionado.CodCarrinho,
                                Session.USUARIO_LOGADO,
                                Session.ATENDIMENTO_ATUAL,
                                itensMarcados);

                    var result = await _carrinhoHandler.HandleExclusaoItens(command);
                    if (result is CarrinhoCommandResult || (result is HandlerResult && ((HandlerResult)result).Sucesso))
                    {
                        await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgItensExcluidos"), AppName, "OK");
                        await Load();
                    }
                    else
                    {
                        await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgErroExcluirItem"), AppName, "OK");
                    }
                }
            }
            catch (Exception ex)
            {
                await UserDialogs.Instance.AlertAsync(ex.Message, AppName);
            }
        }

        // No iOS essas opções só aparecem no menu de um único item (o pressionado). Aqui vale o item marcado
        // ou, sem marcação, a linha selecionada.
        private async Task<ItemCommandResult> ItemUnicoParaAcao()
        {
            if (PedidoSelecionado?.Itens == null)
                return null;

            var marcados = PedidoSelecionado.Itens.Where(x => x.ItemChecado).ToList();
            ItemCommandResult item;
            if (marcados.Count > 1)
            {
                // Pronta Entrega mantém as opções com vários marcados e age sobre o item pressionado (aqui, o tocado).
                if (PedidoSelecionado.NaoEProntaEntrega || !_itemTocado)
                {
                    await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgMarqueSomenteUmItemEdicao"), AppName);
                    return null;
                }
                item = ItemSelecionado;
            }
            else
            {
                item = marcados.FirstOrDefault() ?? (_itemTocado ? ItemSelecionado : null);
            }
            if (item == null || string.IsNullOrEmpty(item.CodProduto))
            {
                await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgMarqueItemEdicao"), AppName);
                return null;
            }
            return item;
        }

        // ItemCarrinhoMenuOptionEditarPreco: tela "Edição de Preço do Item" (EdicaoItemCarrinhoViewController).
        private async Task EditarPrecoItem()
        {
            try
            {
                if (PedidoSelecionado == null || !PedidoSelecionado.PermiteEditarPrecoItem)
                    return;

                var item = await ItemUnicoParaAcao();
                if (item == null)
                    return;

                var edicaoPreco = ServiceLocator.Current.GetInstance<EdicaoPrecoItemViewModel>();
                if (await edicaoPreco.Init(PedidoSelecionado, item))
                    await PopupNavigation.Instance.PushAsync(new PopupPage { Content = new EdicaoPrecoItemView { BindingContext = edicaoPreco } });
            }
            catch (Exception ex)
            {
                await UserDialogs.Instance.AlertAsync(ex.Message, AppName);
            }
        }

        // ItemCarrinhoMenuOptionDesconto: tela "Descontos" (VisualizaDescontoICViewController).
        private async Task VisualizarDescontoItem()
        {
            try
            {
                var item = await ItemUnicoParaAcao();
                if (item == null)
                    return;

                var desconto = ServiceLocator.Current.GetInstance<DescontoItemViewModel>();
                await desconto.Init(PedidoSelecionado, item);
                await PopupNavigation.Instance.PushAsync(new PopupPage { Content = new DescontoItemView { BindingContext = desconto } });
            }
            catch (Exception ex)
            {
                await UserDialogs.Instance.AlertAsync(ex.Message, AppName);
            }
        }

        // ItemCarrinhoMenuOptionEditarLoja: editaLoja (alerta com campo de texto e o nome atual como placeholder).
        // Diferente do iOS (só o item pressionado), grava a loja em todos os itens marcados; sem marcação, no item tocado.
        private async Task EditarLojaItem()
        {
            try
            {
                if (PedidoSelecionado?.Itens == null)
                    return;

                var itens = PedidoSelecionado.Itens.Where(x => x.ItemChecado).ToList();
                if (itens.Count == 0 && _itemTocado && !string.IsNullOrEmpty(ItemSelecionado?.CodProduto))
                    itens.Add(ItemSelecionado);
                if (itens.Count == 0)
                {
                    await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgMarqueItemEdicao"), AppName);
                    return;
                }

                // Placeholder com o nome atual só quando todos os itens têm a mesma loja
                var lojas = itens.Select(x => x.NomeLoja ?? string.Empty).Distinct().ToList();

                var resposta = await UserDialogs.Instance.PromptAsync(new PromptConfig
                {
                    Title = T("CarrinhoBtnEditarLoja"),
                    Placeholder = lojas.Count == 1 ? lojas[0] : string.Empty,
                    OkText = "Ok",
                    CancelText = T("CarrinhoBtnCancelar")
                });
                if (!resposta.Ok)
                    return;

                var repositorio = ServiceLocator.Current.GetInstance<Pegada.Core.Repositories.ItemCarrinhoAcoesRepository>();
                foreach (var item in itens)
                {
                    await repositorio.AtualizarNomeLoja(PedidoSelecionado.CodCarrinho, item.CodItemCarrinho, resposta.Text);
                    item.NomeLoja = resposta.Text;
                }
            }
            catch (Exception ex)
            {
                await UserDialogs.Instance.AlertAsync(ex.Message, AppName);
            }
        }

        private void MarcarItem(ItemCommandResult obj)
        {
            if (obj.CodKit != null)
            {
                foreach (var item in PedidoSelecionado.Itens.Where(x => x.CodKit == obj.CodKit && x.CodDeposito == obj.CodDeposito))
                    item.ItemChecado = !item.ItemChecado;
            }
            else
            {
                obj.ItemChecado = !obj.ItemChecado;
            }

            // Marcar equivale a selecionar a linha: fica cinza e a grade abaixo passa a ser a dela.
            if (obj.ItemChecado)
            {
                LinhaItemDestacada = obj;
                ItemTapped(obj);
                return;
            }
            AtualizarAcoesItem();
        }

        // Ligado pela CarrinhoPage (OnAppearing/OnDisappearing). Com a tela escondida a troca de atendimento não
        // recarrega: o OnAppearing já chama Load() quando o Carrinho volta a aparecer.
        public bool TelaVisivel { get; set; }

        // Pedido de recarga que chegou com um Load() em andamento (ex.: troca de atendimento no meio da leitura):
        // antes era descartado e a lista podia ficar com os carrinhos do atendimento anterior.
        private bool _recarregarAposLoad;

        public async Task Load()
        {

            if (IsLoading)
            {
                _recarregarAposLoad = true;
                return;
            }

            IsLoading = true;
            _recarregarAposLoad = false;

            try
            {
                // loadCarrinhos (iOS): os carrinhos marcados continuam marcados depois de recarregar a lista.
                var codigosMarcados = Pedidos.Where(x => x.CarrinhoChecado).Select(x => x.CodCarrinho).ToList();

                Pedidos.Clear();
                 Pedidos.Clear();
                LinhaCarrinhoDestacada = null;
                if (PedidoSelecionado != null)
                {
                    PedidoSelecionado = new CarrinhoCommandResult();
                    ItemSelecionado = new ItemCommandResult();
                }

                if (Session.ATENDIMENTO_ATUAL != null)
                {
                    // A 1ª leitura só serve para recalcular as quantidades: basta o código de cada carrinho. Antes era um
                    // GetCarrinhos completo (itens, grades e a foto de cada item) jogado fora logo em seguida.
                    var codigosCarrinhos = await _carrinhoRepository.BuscarCodigosCarrinhos(new BuscarCarrinhoCommand(Session.ATENDIMENTO_ATUAL, Session.USUARIO_LOGADO, "1,99", null, null, null, Session.USUARIO_LOGADO.CodPessoa));
                    if (codigosCarrinhos?.Count > 0)
                    {
                        if (_carrinhoRepository is Pegada.Core.Repositories.CarrinhoRepository repositorioQtd)
                            await repositorioQtd.AtualizaQtdCarrinhos(codigosCarrinhos);
                        else
                        {
                            foreach (var codCarrinho in codigosCarrinhos)
                                await _carrinhoRepository.AtualizaQtdCarrinho(codCarrinho);
                        }

                        var comandoCarrinhos = new BuscarCarrinhoCommand(Session.ATENDIMENTO_ATUAL, Session.USUARIO_LOGADO, "1,99", null, null, null, Session.USUARIO_LOGADO.CodPessoa);
                        // Sem a foto de cada item: a tela mostra só a do item selecionado (CarregarFotoItem).
                        var listCarrinhos = _carrinhoRepository is Pegada.Core.Repositories.CarrinhoRepository repositorioPegada
                            ? await repositorioPegada.GetCarrinhosSemFoto(comandoCarrinhos)
                            : await _carrinhoRepository.GetCarrinhos(comandoCarrinhos);

                        foreach (var item in listCarrinhos)
                        {
                            item.CarrinhoChecado = codigosMarcados.Contains(item.CodCarrinho);
                        }
                        // Coleção trocada de uma vez: com Add a lista refazia o layout a cada carrinho (25 lojas = 25 vezes).
                        Pedidos = new ObservableCollection<CarrinhoCommandResult>(listCarrinhos);
                        PedidoSelecionado = Pedidos.FirstOrDefault();
                        ItemSelecionado = PedidoSelecionado.Itens.FirstOrDefault();
                        // Só um carrinho: já fica destacado e com os botões, sem precisar tocar a linha.
                        if (Pedidos.Count == 1)
                            LinhaCarrinhoDestacada = Pedidos[0];
                        else
                            AtualizarAcoesCarrinho();
                    }
                }
            }
            catch (Exception ex)
            {
                await UserDialogs.Instance.AlertAsync($"{ex.Message}", AppName, "OK");
            }
            finally
            {
                IsLoading = false;
            }

            if (_recarregarAposLoad)
            {
                _recarregarAposLoad = false;
                await Load();
            }
        }

        private void PedidoTapped(object Item)
        {
            if (Item == null) return;

            PedidoSelecionado = Item as CarrinhoCommandResult;
            ItemSelecionado = PedidoSelecionado.Itens.FirstOrDefault();
        }

        private void ItemTapped(object Item)
        {
            if (Item == null) return;

            ItemSelecionado = Item as ItemCommandResult;
            _itemTocado = true;
            AtualizarAcoesItem();
        }

        private async void CopiarCarrinho(object obj)
        {
            try
            {
                ClienteCommandResult ClienteSelecionado = (obj as ClienteCommandResult);
                CriarAtendimentoCommand atendimento = new CriarAtendimentoCommand(ClienteSelecionado.CodPessoaCliente,
                                                    Session.USUARIO_LOGADO.CodUsuario, Session.USUARIO_LOGADO.CodMarca, Session.USUARIO_LOGADO.CodInstalacao,
                                                    ClienteSelecionado.Apelido, 1, null, null, null, null, null, 0, 0, null, null, 0, 0, 0, 0, PedidoSelecionado.TipoPedido, 0, 0);

                var command = new CopiarCarrinhoCommand()
                {
                    CodCarrinhoOrigem = PedidoSelecionado.CodCarrinho,
                    CodPessoaCliente = ClienteSelecionado.CodPessoaCliente,
                    Usuario = Session.USUARIO_LOGADO,
                    NovoAtendimento = atendimento
                };

                var result = await _carrinhoHandler.Handle(command) as HandlerResult;
                if (result.Sucesso)
                {
                    await UserDialogs.Instance.AlertAsync($"{T("CarrinhoPageVMMessageCarrinhoCopiadoSucesso")} {result.Result}", AppName, "OK");
                }
                else
                {
                    string message = string.Join("\n", result.ListaErros);
                    await UserDialogs.Instance.AlertAsync($"{T("CarrinhoPageVMMessageNaoFoiPossivelCopiarPedido")} {message}", AppName, "OK");
                }

                await PopupNavigation.Instance.PopAsync();
            }
            catch (Exception ex)
            {
                await UserDialogs.Instance.AlertAsync($"{T("CarrinhoPageVMMessageNaoFoiPossivelCopiarPedido")} {ex.Message}", AppName, "OK");
            }
        }

        // CarrinhoMenuOptionEnviarEmail -> openMailFormWithPedido (CarrinhoViewController, PegadaIOS): carrinhos marcados
        // do mesmo cliente, compositor de e-mail com o PDF em anexo.
        private async void EnviarEmail()
        {
            try
            {
                var marcados = Pedidos.Where(x => x.CarrinhoChecado).ToList();
                if (marcados.Count == 0)
                {
                    await UserDialogs.Instance.AlertAsync(T("PedidoTela_CarrinhoTBCell_carrinho_ParaEnvio"), T("GlobalTituloAtencao"), "OK");
                    return;
                }

                if (marcados.Any(x => x.CodPessoaCliente != marcados[0].CodPessoaCliente))
                {
                    await UserDialogs.Instance.AlertAsync(T("PedidoTela_CarrinhoTB_envioEmailMulti"), T("GlobalTituloAtencao"), "OK");
                    return;
                }

                await ServiceLocator.Current.GetInstance<IEnvioPdfPedidoEmail>().AbrirEmailAsync(marcados, OrigemEnvioPdfEmail.Carrinho);
            }
            catch (Exception ex)
            {
                UserDialogs.Instance.HideLoading();
                await UserDialogs.Instance.AlertAsync(ex.Message, AppName);
            }
        }

        private async void Imprimir(CarrinhoCommandResult obj)
        {
            try
            {
                if (!Pedidos.Any(x => x.CarrinhoChecado))
                {
                    // iOS CarrinhoTBCell_carrinho_NChecado, título Atenção
                    await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgCarrinhoNaoChecado"), T("GlobalTituloAtencao"), "OK");
                    return;
                }
                var marcados = Pedidos.Where(x => x.CarrinhoChecado).ToList();
                UserDialogs.Instance.ShowLoading();
                try
                {
                    await PreencherFotosCarrinhos(marcados);
                }
                finally
                {
                    UserDialogs.Instance.HideLoading();
                }
                await PopupNavigation.Instance.PushAsync(RgPopupUtility.GerarPopupImpressao(marcados, false, out _popupImpressaoViewModel));
            }
            catch (Exception ex)
            {
                await UserDialogs.Instance.AlertAsync(ex.Message, AppName);
            }
        }

        private async void Cancelar()
        {
            try
            {
                if (!Pedidos.Any(x => x.CarrinhoChecado))
                {
                    await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgSelecioneCarrinhoCancelar"), T("GlobalTituloAtencao"), "OK");
                    return;
                }

                // Sim à esquerda e Não à direita (o ConfirmAsync põe o botão OK à direita): OK = Não, resposta invertida.
                var confirm = !await UserDialogs.Instance.ConfirmAsync(T("CarrinhoMsgConfirmaCancelar"), T("GlobalTituloAtencao"), T("PegCadClienteBtnNao"), T("PegCadClienteBtnSim"));
                if (!confirm)
                {
                    return;
                }

                List<HandlerResult> results = new List<HandlerResult>();
                foreach (var item in Pedidos.Where(x => x.CarrinhoChecado))
                {
                    if (item.CodSituacaoPedido == "99")
                    {
                        results.Add(await CancelarCarrinhoCriticado(item.CodCarrinho));
                    }
                    else
                    {
                        // cancelaCarrinho (PegadaIOS, Solicitação #21313): carrinho em digitação é cancelado só no aparelho, com 77
                        // (fora da lista de Pedidos), sem transmitir.
                        var result = await _carrinhoHandler.Handle(new CancelarCarrinhoCommand(item.CodCarrinho, Session.ATENDIMENTO_ATUAL.CodAtendimento, null, "77")) as HandlerResult;
                        if (result.Sucesso)
                            await ServiceLocator.Current.GetInstance<Pegada.Core.Repositories.CriticaCarrinhoRepository>().LimparCriticas(item.CodCarrinho);
                        results.Add(result);
                    }
                }

                // -cancelaCarrinho (CarrinhoViewController, PegadaIOS): sem carrinho em digitação o atendimento
                // é encerrado. Mesmo tratamento do Transmitir: fecha, limpa a sessão e atualiza o badge do Carrinho.
                if (Session.ATENDIMENTO_ATUAL != null)
                {
                    var carrinhosAbertos = await _atendimentoRepository.BuscarCarrinhosAbertos(Session.ATENDIMENTO_ATUAL.CodAtendimento);
                    Session.QtdCar = carrinhosAbertos?.Count ?? 0;

                    if (Session.QtdCar == 0)
                    {
                        await _atendimentoRepository.FecharAtendimento(Session.ATENDIMENTO_ATUAL.CodAtendimento);
                        Session.ATENDIMENTO_ATUAL = null;
                        MessagingCenter.Send<object>(this, "AtendimentoFoiAlterado");
                    }
                }

                if (results.Any(x => !x.Sucesso))
                {
                    string message = string.Empty;
                    foreach (var item in results.Where(x => !x.Sucesso))
                    {
                        message += string.Join("\n", item.ListaErros);
                    }

                    await UserDialogs.Instance.AlertAsync($"{T("CarrinhoPageVMMessageNaoFoiPossivelCancelarPedidos")}. {message}", AppName, "OK");
                }

                if (results.Any(x => x.Sucesso))
                    await UserDialogs.Instance.AlertAsync(T("CarrinhoPageVMMessageCarrinhoCancelado"), AppName, "OK");
                await Load();
            }
            catch (Exception ex)
            {
                await UserDialogs.Instance.AlertAsync($"{T("CarrinhoPageVMMessageNaoFoiPossivelCancelarPedido")} {ex.Message}", AppName, "OK");
            }

        }

        // cancelaCarrinho (CarrinhoViewController, PegadaIOS): carrinho criticado (99) passa para 7 e o cancelamento é sempre
        // transmitido (PutPedido com situação 7 + CheckPedido). O conteúdo do retorno não muda o cancelamento, como no iOS.
        // Diferença: se o servidor não responde, o carrinho volta para 99, para o cancelamento poder ser refeito.
        private async Task<HandlerResult> CancelarCarrinhoCriticado(string codCarrinho)
        {
            var result = await _carrinhoHandler.Handle(new CancelarCarrinhoCommand(codCarrinho, Session.ATENDIMENTO_ATUAL?.CodAtendimento)) as HandlerResult;
            if (!result.Sucesso)
                return result;

            try
            {
                UserDialogs.Instance.ShowLoading($"{T("CarrinhoPageVMMessageTransmitindoPedido")} {codCarrinho}");
                await ServiceUtility.TransmitirPedido(_carrinhoRepository, _parametroSincronizacaRepository, codCarrinho);
                await ServiceUtility.ValidaTransmitirPedido(_carrinhoRepository, _parametroSincronizacaRepository, codCarrinho);
            }
            catch (Exception ex)
            {
                TransmissaoLogger.LogErro($"Cancelar: falha ao transmitir o cancelamento do carrinho {codCarrinho}, voltou para 99", ex);
                await _carrinhoRepository.AlterarSituacao(codCarrinho, "99");
                return new HandlerResult(false) { ListaErros = new List<string> { string.Format(T("CarrinhoMsgNaoFoiPossivelCancelarCarrinho"), codCarrinho), ex.Message } };
            }
            finally
            {
                UserDialogs.Instance.HideLoading();
            }

            await ServiceLocator.Current.GetInstance<Pegada.Core.Repositories.CriticaCarrinhoRepository>().LimparCriticas(codCarrinho);
            TransmissaoLogger.Log($"Cancelar: cancelamento do carrinho criticado {codCarrinho} transmitido.");
            return result;
        }

        private async void Editar(CarrinhoCommandResult obj)
        {
            try
            {
                if (PreventDoubleClick.VerifyClickInterval() <= 0)
                {
                    return;
                }


                var marcados = Pedidos.Where(x => x.CarrinhoChecado).ToList();
                if (marcados.Count == 0)
                {
                    await UserDialogs.Instance.AlertAsync(T("CarrinhoPageVMMessageSelecionarUmPedidoPEditar"), AppName, "OK");
                    return;
                }

                if (!await PodeEditarCarrinhos(marcados))
                    return;

                // iOS: a tela carrega os dados do carrinho em destaque; aqui ele só vale se também estiver marcado.
                if (!marcados.Contains(PedidoSelecionado))
                    PedidoSelecionado = marcados[0];

                var view = ServiceLocator.Current.GetInstance<ICarrinhoFechamentoView>();
                var viewModel = (CarrinhoFechamentoViewModel)ServiceLocator.Current.GetInstance<ICarrinhoFechamentoViewModel>();
                view.SetBindingContext(viewModel);
                viewModel.SetCarrinhoFechamento(PedidoSelecionado);
                viewModel.SetCarrinhosFechamento(marcados);
                viewModel.Init();

                await PopupNavigation.Instance.PushAsync(new PopupPage { Content = view.GetContent() });

            }
            catch (Exception ex)
            {
                await UserDialogs.Instance.AlertAsync(ex.Message, AppName);
            }
        }

        // CarrinhoMenuOptionFinalizar (CarrinhoViewController, PegadaIOS): nenhum item sem grade e, com mais de um carrinho,
        // mesmo tipo de pedido e mesmo grupo. Carrinho sem grupo exige que todos sejam do mesmo cliente.
        private async Task<bool> PodeEditarCarrinhos(List<CarrinhoCommandResult> marcados)
        {
            var primeiro = marcados[0];
            bool clienteValidado = false;

            foreach (var carrinho in marcados)
            {
                var itensSemGrade = await _dataBaseRepository.GetString("TBT_ITEM_CARRINHO", "COUNT(*)", $"CodCarrinho = '{carrinho.CodCarrinho}' AND ItemSemGrade = 1");
                if (int.TryParse(itensSemGrade, out int qtdSemGrade) && qtdSemGrade > 0)
                {
                    string mensagem = $"{T("FechamentoMsgItensSemGrade")} {T("FechamentoMsgPreenchaGrade")}";
                    await UserDialogs.Instance.AlertAsync(marcados.Count > 1 ? $"{carrinho.CodCarrinho}: {mensagem}" : mensagem, T("GlobalTituloAtencao"));
                    return false;
                }

                if (marcados.Count == 1)
                    break;

                if (carrinho.CodTipoPedido != primeiro.CodTipoPedido)
                {
                    await UserDialogs.Instance.AlertAsync(T("FechamentoMsgFecharTipoPedido"), T("GlobalTituloAtencao"));
                    return false;
                }

                bool semGrupo = string.IsNullOrEmpty(carrinho.CodGrupoCliente);
                if (semGrupo)
                {
                    if (!clienteValidado && marcados.Any(x => x.CodPessoaCliente != primeiro.CodPessoaCliente))
                    {
                        await UserDialogs.Instance.AlertAsync(T("FechamentoMsgFecharMesmoCliente"), T("GlobalTituloAtencao"));
                        return false;
                    }
                    clienteValidado = true;
                }
                else if (carrinho.CodGrupoCliente != primeiro.CodGrupoCliente)
                {
                    await UserDialogs.Instance.AlertAsync(T("FechamentoMsgFecharMesmoGrupoCliente"), T("GlobalTituloAtencao"));
                    return false;
                }
            }

            return true;
        }

        private async void ImportarPlanilha(CarrinhoCommandResult obj)
        {
            try
            {
                if (PreventDoubleClick.VerifyClickInterval() <= 0)
                {
                    return;
                }

                string liberaImportacao = await _parametroRepository.BuscarValorParametro(ParametrosSistema.LIBERA);
                string usuarioLiberadoTeste = await _parametroRepository.BuscarValorParametro(ParametrosSistema.USUARIOPARAMETRO);
                if (liberaImportacao == "N" && Session.USUARIO_LOGADO.CodPessoa != usuarioLiberadoTeste)
                {
                    await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgRecursoNaoHabilitado"), AppName, "OK");
                    return;
                }

                if (Device.RuntimePlatform != Device.UWP)
                {
                    await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgRecursoSomenteWindows"), AppName, "OK");
                    return;
                }

                if (Session.ATENDIMENTO_ATUAL == null)
                {
                    await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgAtendimentoParaImportar"), AppName, "OK");
                    return;
                }
                await PopupNavigation.Instance.PushAsync(RgPopupUtility.GerarPopupImportarPlanilha());

            }
            catch (Exception ex)
            {
                await UserDialogs.Instance.AlertAsync(ex.Message, AppName);
            }
        }

        private async Task Transmitir(CarrinhoCommandResult obj)
        {
            TransmissaoLogger.Log("===== Transmitir: início =====");
            try
            {
                if (!Pedidos.Any(x => x.CarrinhoChecado))
                {
                    TransmissaoLogger.Log("Transmitir: nenhum pedido selecionado, abortando.");
                    await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgSelecioneCarrinhoTransmissao"), T("GlobalTituloAtencao"), "OK");
                    return;
                }

                var confirm = await UserDialogs.Instance.ConfirmAsync(T("CarrinhoMsgConfirmaTransmitir"), T("CarrinhoTituloTransmissao"), T("PegCadClienteBtnSim"), T("PegCadClienteBtnNao"));
                if (!confirm)
                {
                    TransmissaoLogger.Log("Transmitir: usuário cancelou a confirmação.");
                    return;
                }

                // transmitirCarrinhosChecados (CarrinhoViewController, PegadaIOS): antes de transmitir qualquer carrinho,
                // valida todos os marcados; a primeira falha interrompe a transmissão de todos.
                foreach (var pedido in Pedidos.Where(x => x.CarrinhoChecado))
                {
                    string erroValidacao = await ValidarTransmissaoIOS(pedido);
                    if (erroValidacao != null)
                    {
                        TransmissaoLogger.Log($"Transmitir: pedido {pedido.CodCarrinho} bloqueado na validação: {erroValidacao}");
                        await UserDialogs.Instance.AlertAsync(erroValidacao, T("CarrinhoTituloTransmissao"), "OK");
                        return;
                    }
                }

                List<string> lstPedidosComErros = new List<string>();
                List<string> lstPedidosComErrosTransmissao = new List<string>();
                List<string> lstPedidosSemErros = new List<string>();
                // Carrinhos processados com crítica (situação 99), com as críticas de cada um.
                List<string> lstPedidosCriticados = new List<string>();
                List<string> itensPoliticaEscolar = new List<string>();
                List<string> itensSemPoliticaEscolar = new List<string>();
                List<WcfModelResult> lstPedidosModel = new List<WcfModelResult>();
                // Pedidos transmitidos com sucesso: recebem o e-mail automático (carrinhosTransmitidos do PegadaIOS).
                var pedidosTransmitidos = new List<CarrinhoCommandResult>();
                foreach (var pedido in Pedidos.Where(x => x.CarrinhoChecado))
                {

                    //string validaValorZerado = await _parametroRepository.BuscarValorParametro(ParametrosSistema.VALIDAZERADO);
                    //if (validaValorZerado == "S")
                    //{

                    //    //valida se ha itens sem preço no carrinho.
                    //    var buscarItemCommand = new BuscarItensCarrinhoCommand() { CodCarrinho = pedido.CodCarrinho };
                    //    var itens = await _carrinhoRepository.BuscarItensCarrinho(buscarItemCommand);

                    //    if (itens.Count > 0)
                    //    {

                    //        string message = "";
                    //        foreach (var item in itens)
                    //        {
                    //            if (item.ValorUnitario == 0)
                    //            {
                    //                message += $"Item {item.CodItemCarrinho} Produto {item.CodProduto} está com o valor zerado, favor corrigir o item para reenviar o pedido.\n";
                    //            }

                    //        }
                    //        if (message.Length > 1)
                    //        {
                    //            await UserDialogs.Instance.AlertAsync($"Pedido {pedido.CodCarrinho} com erro na transmissão.\n" + message, AppName, "OK");
                    //            return;
                    //        }
                    //    }
                    //}


                    //var result = await PedidoEValido(pedido);
                    //if (!result.Sucesso)
                    //{
                    //    lstPedidosComErros.Add(pedido.CodCarrinho);
                    //    lstPedidosComErros.AddRange(result.ListaErros);
                    //    continue;
                    //}

                    //var clienteAtendimento = await _clienteRepository.BuscarClientePorCode(new BuscarClienteCommand(null, null, Session.ATENDIMENTO_ATUAL.CodPessoaCliente, null));

                    //UserDialogs.Instance.ShowLoading($"Transmitindo o cadastro do cliente novo {pedido.CodPessoaCliente} - {pedido.RazaoSocial}");
                    //if (pedido.CodPessoaCliente.Contains("."))
                    //{
                    //    var clienteERP = await _clienteRepository.BuscarClienteIntegrado(pedido.CNPJ);
                    //    if (clienteERP == null)
                    //    {
                    //        var resultTransmissaoCliente = await ServiceUtility.TransmitirCliente(_clienteRepository, _parametroSincronizacaRepository, pedido.CodPessoaCliente);
                    //        if (resultTransmissaoCliente.SUCCESS.ToString().ToUpper() == "TRUE")
                    //        {
                    //            await _clienteRepository.AtualizarClienteIntegrado(pedido.CodPessoaCliente, resultTransmissaoCliente.CODIGO.ToString());
                    //            if (!string.IsNullOrEmpty(resultTransmissaoCliente.CODIGO.ToString()))
                    //            {
                    //                //Atualiza o carrinho com o codigo do cliente do erp, para não dar problema de integração.
                    //                //await _clienteRepository.AtualizarClienteNoCarrinho(pedido.CodCarrinho, resultTransmissaoCliente.CODIGO.ToString());
                    //            }
                    //        }
                    //        else
                    //        {
                    //            if (resultTransmissaoCliente.CODMENSAGEM.ToString().ToUpper() == "ITM002")
                    //            {
                    //                lstPedidosComErrosTransmissao.Add(pedido.CodCarrinho);
                    //                lstPedidosComErrosTransmissao.Add($"Cliente {clienteAtendimento.RazaoSocial}, já esta cadastrado na Pegada, sincronize o app para receber o cliente ou entre em contato com a Pegada.");
                    //                continue;
                    //            }
                    //            else
                    //            {

                    //                lstPedidosComErrosTransmissao.Add(pedido.CodCarrinho);
                    //                lstPedidosComErrosTransmissao.Add("Erro na transmissão do cliente novo: EX: " + resultTransmissaoCliente.EXCEPTION.ToString());
                    //                continue;
                    //            }
                    //        }
                    //    }
                    //    else
                    //    {
                    //        if (string.IsNullOrEmpty(clienteERP.CodPessoaCliente))
                    //        {
                    //            string prefix = clienteERP.CodPessoaCliente.Substring(1);
                    //            if (prefix != "C")
                    //            {
                    //                await _clienteRepository.AtualizarClienteIntegrado(pedido.CodPessoaCliente, clienteERP.CodPessoaCliente);
                    //            }
                    //        }
                    //    }
                    //}
                    //UserDialogs.Instance.HideLoading();



                    // transmitirCarrinhosChecados (PegadaIOS): cliente novo (situação 50) tem o cadastro transmitido antes do pedido
                    // (limpaCadastros + ajustaCadastroClientePreposto + transmitirPessoa). Sucesso → 51 + CodPessoaERP;
                    // ITM002 ou outro erro interrompe a transmissão de todos com a mensagem do iOS (catch externo).
                    var clienteNovo = await ((Pegada.Core.Repositories.ClienteRepository)_clienteRepository).BuscarSituacaoClienteParaTransmissao(pedido.CodPessoaCliente);
                    bool clienteEmDigitacao = clienteNovo?.CodSituacaoCliente == "50";
                    if (clienteEmDigitacao)
                    {
                        TransmissaoLogger.Log($"Transmitir: cliente novo {pedido.CodPessoaCliente} do pedido {pedido.CodCarrinho}, transmitindo o cadastro.");
                        await Pegada.Core.Services.TransmissaoClienteService.PrepararCadastrosParaTransmissao(_clienteRepository, Session.USUARIO_LOGADO.CodPessoa, Session.USUARIO_LOGADO.CodTipoPessoa);
                        UserDialogs.Instance.ShowLoading($"{T("CarrinhoPageVMMessageTransmitindoPedido")} {pedido.CodCarrinho}");
                        await Pegada.Core.Services.TransmissaoClienteService.TransmitirClientes(_clienteRepository, _parametroSincronizacaRepository, new[] { clienteNovo });
                        UserDialogs.Instance.HideLoading();
                    }

                    TransmissaoLogger.Log($"Transmitir: iniciando transmissão do pedido {pedido.CodCarrinho}.");
                    UserDialogs.Instance.ShowLoading($"{T("CarrinhoPageVMMessageTransmitindoPedido")} {pedido.CodCarrinho}");
                    var resultEnvio = await ServiceUtility.TransmitirPedido(_carrinhoRepository, _parametroSincronizacaRepository, pedido.CodCarrinho);
                    TransmissaoLogger.Log($"Transmitir: TransmitirPedido {pedido.CodCarrinho} retornou SUCCESS={resultEnvio?.SUCCESS} CODMENSAGEM={resultEnvio?.CODMENSAGEM} SITUACAO={resultEnvio?.SITUACAO} CODIGO={resultEnvio?.CODIGO} EXCEPTION={resultEnvio?.EXCEPTION}");

                    // iOS (WebservicePedidoHelper transmitirPedido): o resultado que vale é o da confirmação (CheckPedido).
                    var resultTransmissao = await ServiceUtility.ValidaTransmitirPedido(_carrinhoRepository, _parametroSincronizacaRepository, pedido.CodCarrinho);
                    TransmissaoLogger.Log($"Transmitir: ValidaTransmitirPedido {pedido.CodCarrinho} retornou SUCCESS={resultTransmissao?.SUCCESS} CODMENSAGEM={resultTransmissao?.CODMENSAGEM} SITUACAO={resultTransmissao?.SITUACAO} CODIGO={resultTransmissao?.CODIGO} EXCEPTION={resultTransmissao?.EXCEPTION}");

                    // iOS: logo após o CheckPedido, envia os descontos dos itens (putEnviaDescontos), sem tratar o retorno.
                    await Pegada.Core.Services.EnvioDescontosCarrinhoService.EnviarAsync(_carrinhoRepository, _parametroSincronizacaRepository, pedido.CodCarrinho);

                    UserDialogs.Instance.HideLoading();

                    string sucessoRetorno = resultTransmissao?.SUCCESS?.ToString().ToUpper();
                    string codMensagemRetorno = resultTransmissao?.CODMENSAGEM?.ToString();
                    // Servidor manda SITUACAO como texto, número ou lista vazia ("[]"); normaliza antes de comparar.
                    string situacaoRetorno = resultTransmissao?.SITUACAO?.ToString()?.Trim();
                    if (situacaoRetorno == "[]")
                        situacaoRetorno = null;
                    string codigoRetorno = resultTransmissao?.CODIGO?.ToString();
                    string excecaoRetorno = resultTransmissao?.EXCEPTION?.ToString();

                    // transmitirCarrinhosChecados (PegadaIOS): sucesso com situação 99 = pedido processado com crítica;
                    // as críticas vêm no EXCEPTION separadas por "|" e o carrinho volta para a lista como criticado.
                    if (sucessoRetorno == "TRUE" && situacaoRetorno == "99")
                    {
                        var criticas = (excecaoRetorno ?? string.Empty).Split('|').ToList();
                        await RegistrarCriticaTransmissao(pedido.CodCarrinho, codigoRetorno, criticas, lstPedidosCriticados);
                        continue;
                    }

                    if (sucessoRetorno != "TRUE")
                    {
                        // iOS: ITM003 = pedido incompleto; ITM004 = crítica no EXCEPTION. Ambos gravam o carrinho como criticado (99).
                        if (codMensagemRetorno == "ITM003")
                        {
                            await RegistrarCriticaTransmissao(pedido.CodCarrinho, codigoRetorno, new List<string> { T("TransmissaoMsgPedidoIncompleto") }, lstPedidosCriticados);
                            continue;
                        }

                        if (codMensagemRetorno == "ITM004")
                        {
                            await RegistrarCriticaTransmissao(pedido.CodCarrinho, codigoRetorno, new List<string> { excecaoRetorno }, lstPedidosCriticados);
                            continue;
                        }

                        // Demais falhas: o iOS só lista o carrinho. Aqui mostra também o motivo que o servidor mandou,
                        // da confirmação ou, se ela veio vazia, do envio (PutPedido), além do código da mensagem.
                        string motivo = !string.IsNullOrWhiteSpace(excecaoRetorno) ? excecaoRetorno : resultEnvio?.EXCEPTION?.ToString();
                        if (string.IsNullOrWhiteSpace(motivo) && !string.IsNullOrWhiteSpace(codMensagemRetorno))
                            motivo = codMensagemRetorno;

                        TransmissaoLogger.Log($"Transmitir: pedido {pedido.CodCarrinho} com erro na transmissão: {motivo}");
                        lstPedidosComErrosTransmissao.Add(pedido.CodCarrinho);
                        if (!string.IsNullOrWhiteSpace(motivo))
                            lstPedidosComErrosTransmissao.Add(motivo);
                    }
                    else
                    {
                        // Uma linha por pedido; o código do servidor só aparece se for diferente do carrinho.
                        string codigoServidor = resultTransmissao.CODIGO?.ToString();
                        lstPedidosSemErros.Add(string.IsNullOrWhiteSpace(codigoServidor) || codigoServidor == pedido.CodCarrinho
                            ? pedido.CodCarrinho
                            : $"{pedido.CodCarrinho} - {codigoServidor}");

                        //SALVA CARRINHO TRANSMITIDO PARA ABATIMENTO DE ESTOQUE
                        await _carrinhoRepository.CadastraCarrinhoHistorico(pedido.CodCarrinho);
                        TransmissaoLogger.Log($"Transmitir: pedido {pedido.CodCarrinho} transmitido com sucesso, histórico cadastrado.");

                        resultTransmissao.CodCarrinho = pedido.CodCarrinho;
                        lstPedidosModel.Add(resultTransmissao);

                        // transmitirCarrinhosChecados (PegadaIOS): grava a SITUACAO que o servidor devolveu
                        // (updateSituacao:wsRetornoPedido.situacao), não 98 fixo. 98 = "Importado": gravar sempre 98 mandava
                        // para Pedidos como Importado um carrinho que o servidor ainda não tinha processado (ex.: SITUACAO 3).
                        // Só sem situação no retorno é que cai no 98. Gravado carrinho a carrinho, antes do restante.
                        string situacaoGravar = string.IsNullOrWhiteSpace(situacaoRetorno) ? "98" : situacaoRetorno;
                        // iOS: cliente que estava em digitação (50) com classe de risco 4 fica 97, aguardando aprovação do cadastro.
                        if (clienteEmDigitacao && clienteNovo.CodClasseRisco == "4")
                            situacaoGravar = "97";
                        await _carrinhoRepository.AtualizarPedidoImplantado(codigoServidor, situacaoGravar, pedido.CodCarrinho);
                        await ServiceLocator.Current.GetInstance<Pegada.Core.Repositories.CriticaCarrinhoRepository>().LimparCriticas(pedido.CodCarrinho);
                        TransmissaoLogger.Log($"Transmitir: pedido {pedido.CodCarrinho} gravado como {situacaoGravar} (pedido {codigoServidor}), críticas limpas.");

                        // iOS: pedido de cliente que estava em digitação (50) não entra no e-mail automático (carrinhosTransmitidos).
                        if (!clienteEmDigitacao)
                        {
                            pedido.CodPedido = resultTransmissao.CODIGO.ToString();
                            pedidosTransmitidos.Add(pedido);
                        }
                    }
                }

                
                if (lstPedidosComErros.Count() > 0)
                {
                    string message = string.Join("\n", lstPedidosComErros);
                    await UserDialogs.Instance.AlertAsync(T("CarrinhoPageVMMessagePedidoIncompleto") + "\n" + message, T("CarrinhoTituloTransmissao"), "OK");
                }


                if (lstPedidosComErrosTransmissao.Count() > 0)
                {
                    string message = string.Join("\n", lstPedidosComErrosTransmissao);
                    await Pegada.Core.Views.Shared.MensagemRolavelPopup.ExibirAsync(T("CarrinhoPageVMMessagePedidoComErroTransmissao") + "\n" + message, T("CarrinhoTituloTransmissao"));

                }

                if (lstPedidosCriticados.Count > 0)
                {
                    string message = string.Join("\n", lstPedidosCriticados);
                    await Pegada.Core.Views.Shared.MensagemRolavelPopup.ExibirAsync(T("TransmissaoMsgCarrinhoCriticado") + "\n" + message, T("CarrinhoTituloTransmissao"));

                    // Sem pedido transmitido o Load abaixo não roda; recarrega para o carrinho aparecer como criticado.
                    if (lstPedidosSemErros.Count == 0)
                        await Load();
                }

                if (lstPedidosSemErros.Count() > 0)
                {
                    bool atendimentoFechado = false;

                    // transmitiuTodosCarrinhos / deletaAtendimentos (PegadaIOS): só fecha o atendimento quando não sobra carrinho
                    // em digitação (1) nem criticado (99); com criticado ele continua aberto para corrigir e retransmitir.
                    // Verificado uma vez só, depois de todos os 98.
                    if (Session.ATENDIMENTO_ATUAL != null)
                    {
                        var carrinhoEmDigitacao = await _atendimentoRepository.BuscarCarrinhosAbertos(Session.ATENDIMENTO_ATUAL.CodAtendimento);
                        if (carrinhoEmDigitacao == null || carrinhoEmDigitacao.Count == 0)
                        {
                            await _atendimentoRepository.FecharAtendimento(Session.ATENDIMENTO_ATUAL.CodAtendimento);
                            Session.ATENDIMENTO_ATUAL = null;
                            atendimentoFechado = true;
                        }
                        Session.QtdCar = carrinhoEmDigitacao?.Count ?? 0;
                    }

                    string message = T("CarrinhoMsgPedidosEnviadosSucesso") + "\n\n" + string.Join("\n", lstPedidosSemErros.Distinct());
                    await Pegada.Core.Views.Shared.MensagemRolavelPopup.ExibirAsync(message, AppName);
                    await Load();

                    // Atendimento fechado: avisa os cabeçalhos para limpar a descrição (senão parece que segue aberto).
                    // Enviado depois do Load para o Carrinho (que também ouve a mensagem) não recarregar em paralelo.
                    if (atendimentoFechado)
                        MessagingCenter.Send<object>(this, "AtendimentoFoiAlterado");

                    // enviaPedidosPorEmail (iOS): ao confirmar a mensagem de sucesso, oferece o envio do PDF por e-mail ao cliente.
                    if (pedidosTransmitidos.Count > 0)
                        await ServiceLocator.Current.GetInstance<Pegada.Core.Services.PedidoEmailAutomatico>().EnviarAsync(pedidosTransmitidos);
                }

                TransmissaoLogger.Log("===== Transmitir: fim =====");
            }
            catch (Pegada.Core.Services.TransmissaoClienteException ex)
            {
                // iOS: falha no cadastro do cliente novo interrompe a transmissão, mostra o motivo e recarrega os carrinhos.
                TransmissaoLogger.Log($"Transmitir: interrompido no cadastro do cliente novo: {ex.Message}");
                UserDialogs.Instance.HideLoading();
                await UserDialogs.Instance.AlertAsync(ex.Message, T("CarrinhoTituloTransmissao"), "OK");
                await Load();
            }
            catch (Exception ex)
            {
                TransmissaoLogger.LogErro("Transmitir: exceção não tratada", ex);
                UserDialogs.Instance.HideLoading();
                await UserDialogs.Instance.AlertAsync(ex.Message, AppName, "OK");
            }
        }


        //versão 35446
        //private async void Transmitir(CarrinhoCommandResult obj)
        //{
        //    try
        //    {
        //        if (!Pedidos.Any(x => x.CarrinhoChecado))
        //        {
        //            await UserDialogs.Instance.AlertAsync("Você deve selecionar pelo menos 1 pedido para transmitir", AppName, "OK");
        //            return;
        //        }

        //        var confirm = await UserDialogs.Instance.ConfirmAsync($"Deseja realmente transmitir o(os) pedido(os) selecionado(os)?", "Transmitir", "Sim", "Não");
        //        if (!confirm)
        //        {
        //            return;
        //        }

        //        List<string> lstPedidosComErros = new List<string>();
        //        List<string> lstPedidosComErrosTransmissao = new List<string>();
        //        List<string> lstPedidosSemErros = new List<string>();
        //        List<string> itensPoliticaEscolar = new List<string>();
        //        List<string> itensSemPoliticaEscolar = new List<string>();
        //        List<WcfModelResult> lstPedidosModel = new List<WcfModelResult>();
        //        foreach (var pedido in Pedidos.Where(x => x.CarrinhoChecado))
        //        {

        //            string validaValorZerado = await _parametroRepository.BuscarValorParametro(ParametrosSistema.VALIDAZERADO);
        //            if (validaValorZerado == "S") {

        //                //valida se ha itens sem preço no carrinho.
        //                var buscarItemCommand = new BuscarItensCarrinhoCommand() { CodCarrinho = pedido.CodCarrinho };
        //                var itens = await _carrinhoRepository.BuscarItensCarrinho(buscarItemCommand);

        //                if (itens.Count > 0)
        //                {

        //                    string message = "";
        //                    foreach (var item in itens)
        //                    {
        //                        if (item.ValorUnitario == 0)
        //                        {
        //                            message += $"Item {item.CodItemCarrinho} Produto {item.CodProduto} está com o valor zerado, favor corrigir o item para reenviar o pedido.\n";
        //                        }

        //                    }
        //                    if (message.Length > 1)
        //                    {
        //                        await UserDialogs.Instance.AlertAsync($"Pedido {pedido.CodCarrinho} com erro na transmissão.\n" + message, AppName, "OK");
        //                        return;
        //                    }
        //                }
        //            }


        //            var result = await PedidoEValido(pedido);
        //            if (!result.Sucesso)
        //            {
        //                lstPedidosComErros.Add(pedido.CodCarrinho);
        //                lstPedidosComErros.AddRange(result.ListaErros);
        //                continue;
        //            }

        //            var clienteAtendimento = await _clienteRepository.BuscarClientePorCode(new BuscarClienteCommand(null, null, Session.ATENDIMENTO_ATUAL.CodPessoaCliente, null));

        //            UserDialogs.Instance.ShowLoading($"Transmitindo o cadastro do cliente novo {pedido.CodPessoaCliente} - {pedido.RazaoSocial}");
        //            if (pedido.CodPessoaCliente.Contains("."))
        //            {
        //                var clienteERP = await _clienteRepository.BuscarClienteIntegrado(pedido.CNPJ);
        //                if (clienteERP == null)
        //                {
        //                    var resultTransmissaoCliente = await ServiceUtility.TransmitirCliente(_clienteRepository, _parametroSincronizacaRepository, pedido.CodPessoaCliente);
        //                    if (resultTransmissaoCliente.SUCCESS.ToString().ToUpper() == "TRUE")
        //                    {
        //                        await _clienteRepository.AtualizarClienteIntegrado(pedido.CodPessoaCliente, resultTransmissaoCliente.CODIGO.ToString());
        //                        if (!string.IsNullOrEmpty(resultTransmissaoCliente.CODIGO.ToString()))
        //                        {
        //                            //Atualiza o carrinho com o codigo do cliente do erp, para não dar problema de integração.
        //                            //await _clienteRepository.AtualizarClienteNoCarrinho(pedido.CodCarrinho, resultTransmissaoCliente.CODIGO.ToString());
        //                        }
        //                    }
        //                    else
        //                    {
        //                        if (resultTransmissaoCliente.CODMENSAGEM.ToString().ToUpper() == "ITM002")
        //                        {
        //                            lstPedidosComErrosTransmissao.Add(pedido.CodCarrinho);
        //                            lstPedidosComErrosTransmissao.Add($"Cliente {clienteAtendimento.RazaoSocial}, já esta cadastrado na Pegada, sincronize o app para receber o cliente ou entre em contato com a Pegada.");
        //                            continue;
        //                        }
        //                        else
        //                        {

        //                            lstPedidosComErrosTransmissao.Add(pedido.CodCarrinho);
        //                            lstPedidosComErrosTransmissao.Add("Erro na transmissão do cliente novo: EX: " + resultTransmissaoCliente.EXCEPTION.ToString());
        //                            continue;
        //                        }
        //                    }
        //                }
        //                else
        //                {
        //                    if (string.IsNullOrEmpty(clienteERP.CodPessoaCliente))
        //                    {
        //                        string prefix = clienteERP.CodPessoaCliente.Substring(1);
        //                        if (prefix != "C")
        //                        {
        //                            await _clienteRepository.AtualizarClienteIntegrado(pedido.CodPessoaCliente, clienteERP.CodPessoaCliente);
        //                        }
        //                    }
        //                }
        //            }
        //            UserDialogs.Instance.HideLoading();
        //            bool precisaAprovacao = false;

        //            //####################################################################################
        //            //Regra Politica Escolar
        //            //Verifica a data em digitação com a data de hoje
        //            bool temCondicao = false;

        //            var dataHoje = DateTime.Now.ToString("yyyy-MM-ddTHH:mm:ss");
        //            var dataPoliticaEscolar = await _politicaComercialRepository.BuscarDataPoliticaEscolar(dataHoje);

        //            //verifica se existe alguma vigente
        //            if (dataPoliticaEscolar.Count > 0)
        //            {
        //                //dentre as vigentes, verificar se escolheu é MiniVA(Mini Voltas Aulas).
        //                var politicaMiniVA = dataPoliticaEscolar.Where(x => x.CodCondicaoPagamento == pedido.CodCondicaoPagamento && x.CodCondicaoPagamento == "MV3").FirstOrDefault();

        //                //se escolheu
        //                if (politicaMiniVA != null)
        //                {
        //                    //valida se o carrinho esta certo
        //                    var validaItensMiniVA = await _carrinhoRepository.GetItensPoliticaMiniVACarrinho(pedido.CodCarrinho);
        //                    //se não tiver, informa
        //                    if (!validaItensMiniVA)
        //                    {
        //                        await UserDialogs.Instance.AlertAsync($"A condição de pagamento escolhida não pode ser utilizada no carrinho {PedidoSelecionado.CodCarrinho}, por conta da política comercial vigente, favor escolher outra condição de pagamento");
        //                        return;
        //                    }
        //                }

        //                //dentre as vigentes, verificar se escolheu é VA(Voltas Aulas).
        //                var politicaVA = dataPoliticaEscolar.Where(x => x.CodCondicaoPagamento.Contains(pedido.CodCondicaoPagamento)).FirstOrDefault();

        //                //se escolheu
        //                if (politicaVA != null)
        //                {
        //                    //valida se o carrinho esta certo
        //                    var validaItensVA = await _carrinhoRepository.GetItensPoliticaVACarrinho(pedido.CodCarrinho);
        //                    //se não tiver, informa
        //                    if (!validaItensVA)
        //                    {
        //                        await UserDialogs.Instance.AlertAsync($"A condição de pagamento escolhida não pode ser utilizada no carrinho {PedidoSelecionado.CodCarrinho}, por conta da política comercial vigente, favor escolher outra condição de pagamento");
        //                        return;
        //                    }
        //                }
        //            }


        //                //bool isCodPoliticaAtualizado = false;
        //                //var codPoliticaComercialUtilizado = string.Empty;
        //                //if(dataPoliticaEscolar.Count > 0)
        //                //{
        //                //    codPoliticaComercialUtilizado = dataPoliticaEscolar[0].CodPoliticaComercial;
        //                //}
        //                //else
        //                //{
        //                //    codPoliticaComercialUtilizado = string.Empty;
        //                //}


        //                //if (dataPoliticaEscolar.Count > 0)
        //                //{
        //                //    //Verifica se a categoria está inclusa na TBT_POLITICA_COMERCIAL_NIVEL
        //                //    var detalhesDoProduto = await _nivelRepository.GetNiveisProduto(item.CodProduto);
        //                //    var categoriaDoProduto = detalhesDoProduto[1].CodAtributo;
        //                //    var infoPoliticaComercialNiveis = await _politicaComercialRepository.BuscarPoliticaEscolarNiveis(categoriaDoProduto, codPoliticaComercialUtilizado);

        //                //    if (infoPoliticaComercialNiveis.Count > 0)
        //                //    {
        //                //        itensPoliticaEscolar.Add(item.Descricao);

        //                //        string condPagamentoPoliticaEscolar = dataPoliticaEscolar[0].CodCondicaoPagamento;
        //                //        var condPagamento = condPagamentoPoliticaEscolar.Split(',');

        //                //        foreach (string cond in condPagamento)
        //                //        {
        //                //            temCondicao = pedido.CodCondicaoPagamento.Equals(cond);
        //                //            if (temCondicao)
        //                //                break;
        //                //        }
        //                //    }
        //                //    else
        //                //    {
        //                //        itensSemPoliticaEscolar.Add(item.Descricao);
        //                //    }

        //                //}
        //                //if (itensPoliticaEscolar.Count > 0 && itensSemPoliticaEscolar.Count > 0)
        //                //{
        //                //    string mensagem = "O(s) item(s) ";
        //                //    foreach (var msgitem in itensSemPoliticaEscolar)
        //                //    {
        //                //        mensagem += msgitem.ToString() + ", ";
        //                //    }
        //                //    mensagem += "não estão vinculados a Política Escolar. Para continuar, faça o desmembramento de itens!";

        //                //    await UserDialogs.Instance.AlertAsync(mensagem, AppName, "OK");
        //                //    return;
        //                //}
        //                //else if (itensPoliticaEscolar.Count > 0 && itensSemPoliticaEscolar.Count == 0 && temCondicao)
        //                //{
        //                //    if (isCodPoliticaAtualizado == false)
        //                //    {
        //                //        isCodPoliticaAtualizado = await _carrinhoRepository.AtualizarCodPoliticaComercialCarrinho(pedido.CodCarrinho, codPoliticaComercialUtilizado) == true;
        //                //    }
        //                //}
        //                //####################################################################################
        //                //valida desconto
        //            foreach (var item in pedido.Itens)
        //            {
        //                if (item.PercDesc > 0)
        //                {
        //                    var coefiDesconto = await _coeficienteRepository.BuscarCoeficientePorProduto(new BuscarCoeficienteCommand("DESCONTO_MAXIMO", clienteAtendimento.CodigoSegmento, item.CodProduto));

        //                    if (coefiDesconto != null)
        //                    {

        //                        TabelaPrecoResult condicaoPagamento = await _condicaoPagamentoRepository.BuscarCondicaoPagamento(new BuscarCondicaoPagamentoCommand() { CodCondicaoPagamento = pedido.CodCondicaoPagamento });
        //                        string prazoMedio = condicaoPagamento.PrazoMedio > 0 ? condicaoPagamento.PrazoMedio.ToString() : "0";

        //                        var coefiPrazoMedio = await _coeficienteRepository.BuscarCoeficientePrazoMedio(new BuscarCoeficienteCommand("PRAZO", clienteAtendimento.CodigoSegmento, item.CodProduto, prazoMedio));

        //                        decimal coeficiente = coefiDesconto.Coeficiente;
        //                        if (coefiPrazoMedio != null)
        //                        {
        //                            if (coefiPrazoMedio.Coeficiente > 0)
        //                            {
        //                                if (Convert.ToDecimal(prazoMedio) >= 60)
        //                                {
        //                                    if (!string.IsNullOrEmpty(clienteAtendimento.Prazo))
        //                                    {
        //                                        if (Convert.ToDecimal(prazoMedio) > Convert.ToDecimal(clienteAtendimento.Prazo))
        //                                        {
        //                                            coeficiente = coefiDesconto.Coeficiente - coefiPrazoMedio.Coeficiente;
        //                                        }
        //                                        else
        //                                        {
        //                                            coeficiente = coefiDesconto.Coeficiente + coefiPrazoMedio.Coeficiente;
        //                                        }
        //                                    }
        //                                    else
        //                                    {
        //                                        coeficiente = coefiDesconto.Coeficiente - coefiPrazoMedio.Coeficiente;
        //                                    }
        //                                }
        //                                else
        //                                {
        //                                    coeficiente = coefiDesconto.Coeficiente + coefiPrazoMedio.Coeficiente;
        //                                }
        //                            }
        //                        }
        //                        var des = item.PercDesc / 100;
        //                        if (des > coeficiente)
        //                        {
        //                            precisaAprovacao = true;
        //                            break;
        //                        }
        //                    }
        //                    else
        //                    {
        //                        await UserDialogs.Instance.AlertAsync("Não foi encontrado um segmento válido no cliente para o desconto. Sincronize ou entre em contato com a Pegada.", AppName, "OK");
        //                        precisaAprovacao = true;
        //                        break;
        //                    }

        //                } 
        //            }


        //            if (precisaAprovacao)
        //            {
        //                List<string> listCarrinhoPendente = new List<string>();
        //                var desconto = await UserDialogs.Instance.ConfirmAsync($"O Desconto do pedido { pedido.CodCarrinho} é maior que o desconto maximo, seu pedido será enviado para aprovação.", "Deseja continuar", "Sim", "Não");
        //                if (!desconto)
        //                {
        //                    return;
        //                }
        //                else
        //                {
        //                    UserDialogs.Instance.ShowLoading($"Transmitindo o pedido {pedido.CodCarrinho}");
        //                    var resultTransmissao = await ServiceUtility.TransmitirPedidoAprovacao(_carrinhoRepository, _parametroSincronizacaRepository, pedido.CodCarrinho);
        //                    if (resultTransmissao.SUCCESS.ToString().ToUpper() == "FALSE")
        //                    {
        //                        lstPedidosComErrosTransmissao.Add(pedido.CodCarrinho);
        //                        lstPedidosComErrosTransmissao.Add(resultTransmissao.EXCEPTION.ToString());
        //                    }
        //                    else
        //                    {
        //                        lstPedidosSemErros.Add(pedido.CodCarrinho);
        //                        lstPedidosSemErros.Add(resultTransmissao.CODIGO.ToString());

        //                        //SALVA CARRINHO TRANSMITIDO PARA ABATIMENTO DE ESTOQUE
        //                        await _carrinhoRepository.CadastraCarrinhoHistorico(pedido.CodCarrinho);

        //                        resultTransmissao.CodCarrinho = pedido.CodCarrinho;
        //                        lstPedidosModel.Add(resultTransmissao);
        //                        listCarrinhoPendente.Add(pedido.CodCarrinho);
        //                    }
        //                }

        //                var service = new Pegada.Core.Services.ServiceUtility();
        //                var erros = await service.EnviarEmailAprovacao(listCarrinhoPendente);
        //                if (erros.Count() > 0)
        //                {
        //                    // throw new Exception("Pedidos com erros no envio de e-mail.\n" + erros);
        //                    string message = string.Join("\n", erros);
        //                    await UserDialogs.Instance.AlertAsync("Erro no envio de e-mail.\n" + message, AppName, "OK");
        //                }

        //            }
        //            else
        //            {
        //                UserDialogs.Instance.ShowLoading($"Transmitindo o pedido {pedido.CodCarrinho}");
        //                var resultTransmissao = await ServiceUtility.TransmitirPedido(_carrinhoRepository, _parametroSincronizacaRepository, pedido.CodCarrinho);
        //                if (resultTransmissao.SUCCESS.ToString().ToUpper() == "FALSE")
        //                {
        //                    lstPedidosComErrosTransmissao.Add(pedido.CodCarrinho);
        //                    lstPedidosComErrosTransmissao.Add(resultTransmissao.EXCEPTION.ToString());
        //                }
        //                else
        //                {
        //                    lstPedidosSemErros.Add(pedido.CodCarrinho);
        //                    lstPedidosSemErros.Add(resultTransmissao.CODIGO.ToString());

        //                    //SALVA CARRINHO TRANSMITIDO PARA ABATIMENTO DE ESTOQUE
        //                    await _carrinhoRepository.CadastraCarrinhoHistorico(pedido.CodCarrinho);

        //                    resultTransmissao.CodCarrinho = pedido.CodCarrinho;
        //                    lstPedidosModel.Add(resultTransmissao);
        //                }
        //            }
        //        }

        //        UserDialogs.Instance.HideLoading();

        //        if (lstPedidosComErros.Count() > 0)
        //        {
        //            string message = string.Join("\n", lstPedidosComErros);
        //            await UserDialogs.Instance.AlertAsync("Pedidos incompletos.\n" + message, AppName, "OK");
        //        }


        //        if (lstPedidosComErrosTransmissao.Count() > 0)
        //        {
        //            string message = string.Join("\n", lstPedidosComErrosTransmissao);
        //            await UserDialogs.Instance.AlertAsync("Pedidos com erro na transmissão.\n" + message, AppName, "OK");
        //        }

        //        if (lstPedidosSemErros.Count() > 0)
        //        {

        //            foreach (var result in lstPedidosModel)
        //            {
        //                await _carrinhoRepository.AtualizarPedidoImplantado(result.CODIGO.ToString(), result.SITUACAO.ToString(), result.CodCarrinho);

        //                //Atendimento não tem mais carrinho em edição,
        //                //devemos fechar.
        //                var carrinhoEmDigitacao = await _atendimentoRepository.BuscarCarrinhosAbertos(Session.ATENDIMENTO_ATUAL.CodAtendimento);
        //                if (carrinhoEmDigitacao == null || carrinhoEmDigitacao.Count == 0)
        //                {
        //                    await _atendimentoRepository.FecharAtendimento(Session.ATENDIMENTO_ATUAL.CodAtendimento);
        //                    Session.ATENDIMENTO_ATUAL = null;
        //                }
        //            }

        //            string message = string.Join("Pedido(s) enviado(s) com sucesso.\n", lstPedidosSemErros);
        //            await UserDialogs.Instance.AlertAsync(message, AppName);
        //            await Load();
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        UserDialogs.Instance.HideLoading();
        //        await UserDialogs.Instance.AlertAsync(ex.Message, AppName, "OK");
        //    }
        //}
        private async Task<HandlerResult> PedidoEValido(CarrinhoCommandResult pedido)
        {
            HandlerResult result = new HandlerResult(true);

            /*Validação de campos*/
            if (pedido.DataEntrega == null || pedido.DataEntrega <= DateTime.Now.Date)
                result.ListaErros.Add($"É necessário informar a data de entrega válida para o carrinho.");

            if (string.IsNullOrEmpty(pedido.CodCondicaoPagamento))
                result.ListaErros.Add($"É necessário informar a condição de pagamento para o pedido");


            
            var valorMinimoPedido = await _parametroRepository.BuscarParametroPorTipoPedido(pedido.CodTipoPedido, "20");
            if (pedido.ValorTotalLiquido < valorMinimoPedido)
                result.ListaErros.Add($"O valor total de seu pedido {pedido.ValorTotalLiquido.ToString("C")}, é menor do que o valor mínima necessário {valorMinimoPedido.ToString("C")} para confirmar.");

            var quantidadeMinima = await _parametroRepository.BuscarParametroPorTipoPedido(pedido.CodTipoPedido, "4");
            if (pedido.QtdTotal < quantidadeMinima)
                result.ListaErros.Add($"O pedido não alcançou a quantidade mínima de {quantidadeMinima}");

            //$$$$$$$$$$$$$$$$$$$$$$$$$$$$
            //minimo parcela
            if (pedido.CodTipoPedido != "23") {
                var valorDuplicata = pedido.ValorTotalLiquido / pedido.qtdParcela;
                var valorMinimoParcela = await _parametroRepository.BuscarParametroPorTipoPedido(pedido.CodTipoPedido, "2");
                if (valorDuplicata < valorMinimoParcela)
                    result.ListaErros.Add($"Não foi possível realizar a transmissão, pois o pedido {pedido.CodCarrinho} não atingiu o valor mínimo por duplicata {valorMinimoParcela.ToString("C")}. ");
            }
            //$$$$$$$$$$$$$$$$$$$$$$$$$$$$

            if (pedido.IndValidaPrazo > 0)
            {
                var buscarItemCommand = new BuscarItensCarrinhoCommand() { CodCarrinho = pedido.CodCarrinho };
                var itensCarrinhos = await _carrinhoRepository.BuscarItensCarrinho(buscarItemCommand);
                foreach(var ic in itensCarrinhos)
                {
                    var dataMinima = await _carrinhoRepository.GetDataMinimaPorPedido(pedido.CodCarrinho, pedido.CodTipoPedido);
                    var fabricas = await _carrinhoRepository.BuscarFabricasPorCarrinho(pedido.CodCarrinho);

                    var semanaFabricas = new List<SemanaResult>();
                    foreach (var f in fabricas)
                    {
                        var sf = new SemanaResult();
                        sf.CodLinha = f.CodLinha;
                        sf.CodFabrica = f.CodFabrica;
                        sf.Descricao = f.Descricao;

                        semanaFabricas.Add(sf);
                    }

                    var commandFabrica = new FabricaCommand(semanaFabricas, dataMinima, DateTime.Now, PedidoSelecionado.IndValidaPrazo, ic.CodProduto, Session.ATENDIMENTO_ATUAL?.CodTabelaPreco, null);
                    var semanas = await _semanaRepository.BuscarSemanasPorFabrica(commandFabrica);

                    if (semanas.Count == 0)
                    {
                        result.ListaErros.Add($"Produto {ic.CodProduto} está fora do período de venda ");
                    }
                }
            }

            if (result.ListaErros.Count > 0)
            {
                result.Sucesso = result.ListaErros.Count == 0;
                return result;
            }


            /*Validação de regras de negócio*/
            //decimal valorMinimo = await _parametroRepository.BuscarMinimoPorTipoPedido(pedido.CodTipoPedido);
            //var minimoDuplicata = await _parametroRepository.BuscarValorParametro(ParametrosSistema.MINIMODUPLICATA);
            //decimal valorMinimoDuplicata = !string.IsNullOrEmpty(minimoDuplicata) ? decimal.Parse(minimoDuplicata) : 0;
            //TabelaPrecoResult condicaoPagamento = await _condicaoPagamentoRepository.BuscarCondicaoPagamento(new BuscarCondicaoPagamentoCommand() { CodCondicaoPagamento = pedido.CodCondicaoPagamento });
            //if (valorMinimo > 0 && pedido.ValorTotal < valorMinimo)
            //    result.ListaErros.Add($"Valor mínimo do pedido é R$ {valorMinimo.ToString("N2")}");

            //if (valorMinimoDuplicata > 0 && condicaoPagamento.QtdParcela > 0)
            //{
            //    if ((pedido.ValorTotal / condicaoPagamento.QtdParcela) < valorMinimoDuplicata)
            //        result.ListaErros.Add($"Valor mínimo da duplicata é R$ {valorMinimoDuplicata.ToString("N2")}");
            //}

            var validacoes = await _carrinhoRepository.ValidacoesDoCarrinho(PedidoSelecionado.CodCarrinho);
            result.ListaErros.AddRange(validacoes);
            

            result.Sucesso = result.ListaErros.Count() == 0;
            return result;
        }
        private async Task Copiar(CarrinhoCommandResult obj)
        {
            //await UserDialogs.Instance.AlertAsync("Função indisponível.", AppName, "OK");
            //return;

            if (!Pedidos.Any(x => x.CarrinhoChecado))
            {
                await UserDialogs.Instance.AlertAsync(T("CarrinhoPageVMMessagePrecisaMarcarPedido"), AppName, "OK");
                return;
            }

            if (Pedidos.Any(x => x.CarrinhoChecado && x.TipoPedido == "Pedido Pronta Entrega"))
            {
                await UserDialogs.Instance.AlertAsync(T("CarrinhoMsgCopiaSomentePedidoNormal"), AppName, "OK");
                return;
            }

            var page = await RgPopupUtility.GerarPopupCopiaPedido(PedidoSelecionado);
            await PopupNavigation.Instance.PushAsync(page);
        }

        public async void TrocarAtendimento(object obj)
        {
            if (!TelaVisivel)
                return;
            await Load();
        }

        private async void Load(object obj)
        {
            await Load();
        }

        private async void ModificarCarrinhoAlterado(ICarrinhoFechamentoViewModel sender, CarrinhoFechamentoCommandResult parameter)
        {
            var listCarrinhos = await _carrinhoRepository.GetCarrinhos(new BuscarCarrinhoCommand(Session.ATENDIMENTO_ATUAL, Session.USUARIO_LOGADO, "1,99", null, parameter.CodCarrinho));
            if (listCarrinhos?.Count > 0)
            {
                var pedido = listCarrinhos.Where(x => x.CodCarrinho == parameter.CodCarrinho).FirstOrDefault();
                foreach (var item in Pedidos)
                {
                    if (item.CodCarrinho == parameter.CodCarrinho)
                    {
                        item.CifFob = parameter.TipoFrete == "FOB" ? "F" : "C";
                        item.CodCondicaoPagamento = parameter.CodCondicaoPagamento;
                        item.CondicaoPagamento = parameter.CondicaoPagamento;
                        item.CodTabelaPreco = parameter.CodTabelaPreco;
                        item.TabelaPreco = parameter.TabelaPreco;
                        item.OrdemCompra = parameter.OrdemCompra;
                        item.Observacoes = parameter.Observacao;
                        item.DataEntrega = parameter.DataEntrega;
                        item.PrazoMedio = parameter.PrazoMedio;
                        item.PrazoAdicional = parameter.PrazoAdicional;
                        item.PedidoBonificado = parameter.PedidoBonificado;
                        item.CodEvento = parameter.CodEvento;

                        item.CupomChave = parameter.CupomChave;

                        item.PercentualDesconto = pedido.PercentualDesconto;
                        item.PercentualDesconto1 = pedido.PercentualDesconto1;
                        item.PercentualDesconto2 = pedido.PercentualDesconto2;
                        item.PercentualDesconto3 = pedido.PercentualDesconto3;
                        item.ValorTotalLiquido = pedido.ValorTotalLiquido;
                        item.ValorTotal = pedido.ValorTotal;
                        item.Itens = new ObservableCollection<ItemCommandResult>(pedido.Itens);
                    }
                }
            }

        }
        private async void TrocarClienteDoCarrinho(object obj)
        {
            try
            {
                await PopupNavigation.Instance.PushAsync(RgPopupUtility.GerarPopupAtendimento(PedidoSelecionado?.CodCarrinho));
            }
            catch (Exception ex)
            {

            }
        }

        private async void Agrupar(object obj)
        {
            try
            {
                string DiasEntregaInicio = await _parametroRepository.BuscarValorParametro("DIASENTREGAINI");
                if (string.IsNullOrEmpty(DiasEntregaInicio))
                {
                    DiasEntregaInicio = "-30 day";
                }

                string DiasEntregaFim = await _parametroRepository.BuscarValorParametro("DIASENTREGAFIM");
                if (string.IsNullOrEmpty(DiasEntregaFim))
                {
                    DiasEntregaFim = "+30 day";
                }

                List<CarrinhoCommandResult> pedidosChecados = Pedidos.Where(x => x.CarrinhoChecado).ToList<CarrinhoCommandResult>();

                if (pedidosChecados.Count > 1)
                {
                    ClienteCommandResult ClienteSelecionado = (obj as ClienteCommandResult);
                    List<CarrinhoCommandResult> listaPedidos = new List<CarrinhoCommandResult>();

                    //%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
                    //VALIDA PEDIDO FILHO NO AGRUPAMENTO
                    var pedidoFilho = pedidosChecados.Where(x => x.PedidoMae != null).FirstOrDefault();
                    if (pedidoFilho != null) {

                        foreach (var car in pedidosChecados) {
                            if (car.CodCarrinho != pedidoFilho.CodCarrinho) {
                                foreach (var item in car.Itens)
                                {
                                    var possui = pedidoFilho.Itens.Where(x => x.CodProduto == item.CodProduto && x.CodDeposito == item.CodDeposito).FirstOrDefault();
                                    if (possui != null)
                                    {
                                        await UserDialogs.Instance.AlertAsync(string.Format(T("CarrinhoMsgAgruparPedidoMae"), item.CodProduto), T("GlobalTituloAviso"), "OK");
                                        return;
                                    }
                                }
                            }
                        }
                    }

                    //%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
                    string CodTipoPedido = pedidosChecados[0].CodTipoPedido;
                    string codCarrinhoQuebra = "";
                    string pedidoMae = null;

                    var pedidoFuturo = pedidosChecados.Where(x => x.CodDeposito == "2").FirstOrDefault();

                    if (pedidoFuturo != null)
                    {
                        CodTipoPedido = pedidoFuturo.CodDeposito;
                        listaPedidos.Add(pedidoFuturo);

                        string DiasAgrupoInicio = await _parametroRepository.BuscarValorParametro("DIASAGRUPAINI");
                        if (string.IsNullOrEmpty(DiasAgrupoInicio))
                        {
                            DiasAgrupoInicio = "-30 day";
                        }

                        string DiasAgrupaFim = await _parametroRepository.BuscarValorParametro("DIASAGRUPAFIM");
                        if (string.IsNullOrEmpty(DiasAgrupaFim))
                        {
                            DiasAgrupaFim = "+30 day";
                        }

                        string carrinhosCheckedStg = "";
                        foreach (var car in pedidosChecados)
                        {
                            if (carrinhosCheckedStg.Length == 0)
                            {
                                carrinhosCheckedStg = $"'{car.CodCarrinho}'";
                            }
                            else
                            {
                                carrinhosCheckedStg += $",'{car.CodCarrinho}'";
                            }
                        }


                        var respeitaQuebra = true;
                        foreach (var pedido in pedidosChecados)
                        {
                            if (string.IsNullOrEmpty(pedidoMae) && pedido.PedidoMae != null) {
                                pedidoMae = pedido.PedidoMae;
                            }
                            foreach (var itemPedido in pedido.Itens)
                            {
                                codCarrinhoQuebra = await _carrinhoRepository.QuebrarPedidoAgrupamento(
                                new QuebrarPedidoCommand(
                        Session.ATENDIMENTO_ATUAL.CodAtendimento,
                        Session.ATENDIMENTO_ATUAL.CodPessoaCliente,
                        Session.ATENDIMENTO_ATUAL.CodPessoaRepresentante,
                        Session.ATENDIMENTO_ATUAL.CodPessoaRepresentante,//preposto
                        null,
                        Session.ATENDIMENTO_ATUAL.CodTabelaPreco,
                        null,
                        null,
                        null
                        ));

                                if (codCarrinhoQuebra == pedidoFuturo.CodCarrinho)
                                {
                                    respeitaQuebra = true;
                                }
                                else
                                {
                                    respeitaQuebra = false;
                                    break;
                                }
                            }

                            if (respeitaQuebra && pedidoFuturo.CodCarrinho != pedido.CodCarrinho)
                            {
                                listaPedidos.Add(pedido);
                            }
                        }

                        if (listaPedidos.Count > 1)
                        {
                            AgruparCarrinhoCommand command = new AgruparCarrinhoCommand
                            (
                                Session.USUARIO_LOGADO,
                                Session.ATENDIMENTO_ATUAL,
                                listaPedidos,
                                listaPedidos[0].CodTipoPedido,
                                listaPedidos[0].CodDeposito
                            );

                            var result = await _carrinhoHandler.Handle(command) as HandlerResult;

                            if (result != null && result.Sucesso)
                            {
                                //cancela carrinho no servidor
                                foreach (var pedido in pedidosChecados)
                                {
                                    if (pedido.IndEmAlocacao == 1)
                                    {
                                        var car = await _carrinhoRepository.GetCarrinhoForCode(pedido.CodCarrinho);
                                        if (car.CodSituacaoPedido == "7")
                                        {
                                            var resultTransmissao = await ServiceUtility.CancelarPedido(_carrinhoRepository, _parametroSincronizacaRepository, pedido.CodCarrinho);
                                        }
                                    }
                                }

                                //atualiza itens carrinho
                                await _carrinhoRepository.AtualizaItensImediatosAgrupados(result.Result);
                                await UserDialogs.Instance.AlertAsync(T("CarrinhoPageVMMessagePedidosForamAgrupados"), AppName, "OK");
                                await Load();
                                return;
                            }
                            else
                            {
                                var model = result as HandlerResult;
                                string message = string.Join("\n", result.ListaErros);
                                await UserDialogs.Instance.AlertAsync($"{T("CarrinhoPageVMMessageErroaoAgrupar")} \n{message}", AppName, "OK");
                            }
                        }
                        else
                        {
                            await UserDialogs.Instance.AlertAsync(T("CarrinhoPageVMMessageSelecionarDoisPedidosValidos"), AppName, "OK");
                        }

                    }
                    else
                    {
                        //O primeiro pedido é a base entao ja inclui
                        listaPedidos.Add(pedidosChecados[0]);
                        
                        for (int i = 1; i < pedidosChecados.Count; i++)
                        {
                            var pedido = pedidosChecados[i];
                            //1 - Verificar se pedidos sao do mesmo tipo
                            if (CodTipoPedido == pedido.CodTipoPedido)
                            {
                                
                                var respeitaQuebra = true;

                                if (string.IsNullOrEmpty(pedidoMae) && pedido.PedidoMae != null)
                                {
                                    pedidoMae = pedido.PedidoMae;
                                }

                                // 2 - Verificar se itens do pedido respeitam regra de quebra
                                foreach (var itemPedido in pedido.Itens)
                                {
                                    codCarrinhoQuebra = await _carrinhoRepository.QuebrarPedido(
                                    new QuebrarPedidoCommand(
                                        Session.ATENDIMENTO_ATUAL.CodAtendimento,
                                        Session.ATENDIMENTO_ATUAL.CodPessoaCliente,
                                        Session.ATENDIMENTO_ATUAL.CodPessoaRepresentante,
                                        Session.ATENDIMENTO_ATUAL.CodPessoaRepresentante,//preposto
                                        null,
                                        Session.ATENDIMENTO_ATUAL.CodTabelaPreco,
                                        null,
                                        null,
                                        null
                                        ));

                                    if (codCarrinhoQuebra == pedidosChecados[0].CodCarrinho)
                                    {
                                        respeitaQuebra = true;
                                    }
                                    else
                                    {
                                        respeitaQuebra = false;
                                        break;
                                    }
                                }
                                if (respeitaQuebra)
                                {
                                    listaPedidos.Add(pedido);
                                }
                            }
                            else
                            {
                                await UserDialogs.Instance.AlertAsync(T("CarrinhoPageVMMessagePedidodsPrecisamSerMesmoTipo"), AppName, "OK");
                            }
                        }
                        if (listaPedidos.Count > 1)
                        {
                            AgruparCarrinhoCommand command = new AgruparCarrinhoCommand
                            (
                                Session.USUARIO_LOGADO,
                                Session.ATENDIMENTO_ATUAL,
                                listaPedidos,
                                listaPedidos[0].CodTipoPedido,
                                null,
                                pedidoMae
                            );

                            var result = await _carrinhoHandler.Handle(command) as HandlerResult;

                            if (result != null && result.Sucesso)
                            {

                                await UserDialogs.Instance.AlertAsync(T("CarrinhoPageVMMessagePedidosForamAgrupados"), AppName, "OK");
                                await Load();
                                return;
                            }
                            else
                            {
                                var model = result as HandlerResult;
                                string message = string.Join("\n", result.ListaErros);
                                await UserDialogs.Instance.AlertAsync($"{T("CarrinhoPageVMMessageErroaoAgrupar")} \n{message}", AppName, "OK");
                            }
                        }
                        else
                        {
                            await UserDialogs.Instance.AlertAsync(T("CarrinhoPageVMMessageSelecionarDoisPedidosValidos"), AppName, "OK");
                        }
                    }
                }
                else
                {
                    await UserDialogs.Instance.AlertAsync(T("CarrinhoPageVMMessageSelecionarDoisPedidosPAgrupar"), AppName, "OK");
                }
            }
            catch (Exception ex)
            {
                await UserDialogs.Instance.AlertAsync(ex.Message, AppName);
            }
        }

        // Popup de impressão aberto por esta tela (só ele pode pedir a exibição do PDF aqui).
        private ICarrinhoImpressaoViewModel _popupImpressaoViewModel;

        //Recebe o path do PDF pelo popup(atraves do message center)
        private async void ExibirImpressao(ICarrinhoImpressaoViewModel sender, string path)
        {
            // A mensagem chega a todas as telas inscritas (o Imprimir da tela de Pedido também abria o PDF aqui).
            if (sender == null || !ReferenceEquals(sender, _popupImpressaoViewModel))
                return;
            _popupImpressaoViewModel = null;

            if (!string.IsNullOrEmpty(path))
                _printService.OpenPdf(path);
        }
        #endregion

        private static string T(string chave) => new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage(chave);

        // transmitirCarrinhosChecados (CarrinhoViewController.m, PegadaIOS): se o total líquido mínimo (soma dos
        // ValorUnitarioLiquidoOriginal) passa do total líquido, cada item é comparado com o mínimo permitido pelo
        // PercentualAjustePrecoItem do cliente. Retorna a mensagem do iOS ou null quando o carrinho pode seguir.
        private static async Task<string> ValidarDescontoMaximoTransmissao(CarrinhoCommandResult carrinho)
        {
            // Carrinhos sendo cancelados (situação 7/77) não passam pela validação.
            if (carrinho.CodSituacaoPedido == "7" || carrinho.CodSituacaoPedido == "77")
                return null;

            var repositorio = ServiceLocator.Current.GetInstance<Pegada.Core.Repositories.ItemCarrinhoAcoesRepository>();

            decimal? totalMinimo = await repositorio.BuscarValorTotalLiquidoMinimo(carrinho.CodCarrinho);
            decimal? total = await repositorio.BuscarValorTotalLiquido(carrinho.CodCarrinho);
            if (!totalMinimo.HasValue || !total.HasValue || totalMinimo.Value <= total.Value)
                return null;

            string percentualCliente = await repositorio.BuscarPercentualAjustePrecoItem(carrinho.CodPessoaCliente);
            if (percentualCliente == null)
                return T("CarrinhoMsgDescontoMaximoExcedidoPedido");

            decimal percentual = LerDecimalIOS(percentualCliente);
            foreach (var item in await repositorio.BuscarPrecosItensCarrinho(carrinho.CodCarrinho))
            {
                decimal original = item.ValorUnitarioLiquidoOriginal ?? 0;
                decimal minimo = original - (percentual * original / 100);
                decimal liquido = item.ValorUnitarioLiquido ?? 0;

                if (minimo > liquido)
                {
                    // "%.2f" do iOS convertido de volta em NSDecimalNumber: duas casas, sem zeros à direita, ponto decimal.
                    decimal percentualAlterado = Math.Round((minimo - liquido) / minimo * 100, 2, MidpointRounding.AwayFromZero);
                    var invariante = System.Globalization.CultureInfo.InvariantCulture;
                    return $"{T("EdicaoPrecoItemMsgDescontoMaximo")} ({LerDecimalIOS(percentualCliente).ToString("0.##########", invariante)}%)\n" +
                           $" {T("EdicaoPrecoItemMsgPercentualAlterado")} ({percentualAlterado.ToString("0.##", invariante)}%)";
                }
            }

            return null;
        }

        // transmitirCarrinhosChecados (CarrinhoViewController.m, PegadaIOS): validações feitas antes de transmitir, na ordem
        // do iOS. Retorna a mensagem da primeira falha ou null quando o carrinho pode seguir.
        private async Task<string> ValidarTransmissaoIOS(CarrinhoCommandResult c)
        {
            // Carrinhos sendo cancelados (situação 7/77) não passam pela validação.
            if (c.CodSituacaoPedido == "7" || c.CodSituacaoPedido == "77")
                return null;

            var itensSemGrade = await _dataBaseRepository.GetString("TBT_ITEM_CARRINHO", "COUNT(*)", $"CodCarrinho = '{c.CodCarrinho}' AND ItemSemGrade = 1");
            if (int.TryParse(itensSemGrade, out int qtdSemGrade) && qtdSemGrade > 0)
                return $"{T("TransmissaoMsgItensSemGrade")}{T("TransmissaoMsgPreenchaGradeFechamento")}";

            // Descontos 2 a 5 do item precisam ter o registro na TBT_ITEM_CARRINHO_DESC (DescontoCliente validaDesconto).
            var errosDesconto = await _carrinhoRepository.ValidacoesDoCarrinho(c.CodCarrinho);
            if (errosDesconto?.Count > 0)
                return errosDesconto[0];

            string erroDescontoMaximo = await ValidarDescontoMaximoTransmissao(c);
            if (erroDescontoMaximo != null)
                return erroDescontoMaximo;

            if (c.DataEntrega == null)
                return $"{T("TransmissaoMsgDataEntrega")} '{c.CodCarrinho}'!";

            // Carrinho com item de Estoque Futuro não pode ter entrega antes da maior data de disponibilidade dos itens.
            var dataMinimaEstoqueFuturo = await _carrinhoRepository.BuscarDataMinimaEstoqueFuturo(c.CodCarrinho);
            if (dataMinimaEstoqueFuturo.HasValue && dataMinimaEstoqueFuturo.Value > c.DataEntrega.Value.Date)
                return $"Data de entrega {c.DataEntrega.Value:dd/MM/yyyy} do carrinho {c.CodCarrinho}, é menor que a data mínima {dataMinimaEstoqueFuturo.Value:dd/MM/yyyy} disponivel para o carrinho!";

            if (string.IsNullOrEmpty(c.CodCondicaoPagamento))
                return $"{T("TransmissaoMsgCondPgto")} '{c.CodCarrinho}'!";

            if (string.IsNullOrEmpty(c.CifFob))
                return $"{T("TransmissaoMsgTipoFrete")} '{c.CodCarrinho}'!";

            var invariante = System.Globalization.CultureInfo.InvariantCulture;

            // Solicitação #17523 (iOS): tipo 23 não valida o mínimo por duplicata.
            if (c.CodTipoPedido != "23")
            {
                decimal valorMinimoParcela = await _parametroRepository.BuscarParametroPorTipoPedido(c.CodTipoPedido, "2");
                // iOS divide em float: sem parcelas o resultado é infinito e a validação passa.
                if (c.qtdParcela > 0 && c.ValorTotalLiquido / c.qtdParcela < valorMinimoParcela)
                    return $"{T("TransmissaoMsgNaoPossivelTransmissao")} {c.CodCarrinho} {T("TransmissaoMsgMinimoDuplicata")} ({valorMinimoParcela.ToString("0.00", invariante)})!";
            }

            decimal valorMinimoPedido = await _parametroRepository.BuscarParametroPorTipoPedido(c.CodTipoPedido, "20");
            if (c.ValorTotalLiquido < valorMinimoPedido)
                return $"{T("TransmissaoMsgMinimoPedido")} {c.ValorTotalLiquido.ToString("0.##########", invariante)}{T("TransmissaoMsgMinimoPedido2")} {valorMinimoPedido.ToString("0.##########", invariante)}{T("TransmissaoMsgMinimoPedido3")}";

            decimal quantidadeMinima = await _parametroRepository.BuscarParametroPorTipoPedido(c.CodTipoPedido, "4");
            if (c.QtdTotal < quantidadeMinima)
                return $"{T("TransmissaoMsgQtdMinima")} {quantidadeMinima.ToString("0.##########", invariante)}. ";

            if (c.DataEntrega.Value.Date < DateTime.Today)
                return $"{T("TransmissaoMsgDataValida")} '{c.CodCarrinho}' {T("TransmissaoMsgDataValida2")}";

            // Tipo de pedido que valida prazo: todo produto precisa ter semana de venda disponível.
            if (c.IndValidaPrazo > 0)
            {
                // Semanas dataMinimaForLinha; sem data pela linha, hoje + dias do parâmetro 1 do tipo de pedido.
                // GetDataMinimaPorPedido lança exceção quando o tipo de pedido não tem o parâmetro 1.
                DateTime? dataMinima = null;
                try { dataMinima = await _carrinhoRepository.GetDataMinimaPorPedido(c.CodCarrinho, c.CodTipoPedido); }
                catch (Exception ex) { TransmissaoLogger.Log($"Transmitir: data mínima do carrinho {c.CodCarrinho} não encontrada: {ex.Message}"); }
                if (!dataMinima.HasValue)
                    dataMinima = DateTime.Today.AddDays((double)await _parametroRepository.BuscarParametroPorTipoPedido(c.CodTipoPedido, "1"));

                var semanaFabricas = (await _carrinhoRepository.BuscarFabricasPorCarrinho(c.CodCarrinho))
                    .Select(f => new SemanaResult { CodLinha = f.CodLinha, CodFabrica = f.CodFabrica, Descricao = f.Descricao })
                    .ToList();

                var itens = await _carrinhoRepository.BuscarItensCarrinho(new BuscarItensCarrinhoCommand() { CodCarrinho = c.CodCarrinho });
                foreach (var ic in itens)
                {
                    var commandFabrica = new FabricaCommand(semanaFabricas, dataMinima, DateTime.Now, c.IndValidaPrazo, ic.CodProduto, c.CodTabelaPreco, null);
                    var semanas = await _semanaRepository.BuscarSemanasPorFabrica(commandFabrica);
                    if (semanas == null || semanas.Count == 0)
                        return $"Produto {ic.CodProduto} está fora do período de venda";
                }
            }

            return null;
        }

        // CarrinhoMenuOptionVerCritica (CarrinhoViewController, PegadaIOS): críticas gravadas do carrinho em destaque.
        private async Task VerCritica()
        {
            try
            {
                if (PreventDoubleClick.VerifyClickInterval() <= 0 || !MostraVerCritica)
                    return;

                var criticas = await _carrinhoRepository.BuscarCriticas(PedidoSelecionado.CodCarrinho);
                if (criticas == null || criticas.Count == 0)
                {
                    await UserDialogs.Instance.AlertAsync(T("PedidoPageVMMessageCriticaNaoBaixada"), AppName, "OK");
                    return;
                }

                await PopupNavigation.Instance.PushAsync(RgPopupUtility.VerCritica(PedidoSelecionado, criticas));
            }
            catch (Exception ex)
            {
                await UserDialogs.Instance.AlertAsync(ex.Message, AppName, "OK");
            }
        }

        // Carrinho criticado no retorno da transmissão: grava situação 99 + críticas (iOS updateSituacao) e guarda para o aviso.
        private async Task RegistrarCriticaTransmissao(string codCarrinho, string codPedido, List<string> criticas, List<string> lstPedidosCriticados)
        {
            TransmissaoLogger.Log($"Transmitir: pedido {codCarrinho} processado com crítica: {string.Join(" | ", criticas)}");

            var repositorio = ServiceLocator.Current.GetInstance<Pegada.Core.Repositories.CriticaCarrinhoRepository>();
            await repositorio.GravarCriticas(codCarrinho, "99", codPedido, criticas);

            lstPedidosCriticados.Add(codCarrinho);
            lstPedidosCriticados.AddRange(criticas.Where(x => !string.IsNullOrWhiteSpace(x)));
        }

        // NSDecimalNumber decimalNumberWithString: lê com ponto decimal; texto inválido vira 0.
        private static decimal LerDecimalIOS(string texto)
        {
            return decimal.TryParse((texto ?? string.Empty).Trim(), System.Globalization.NumberStyles.Number,
                System.Globalization.CultureInfo.InvariantCulture, out decimal valor) ? valor : 0;
        }
    }
}