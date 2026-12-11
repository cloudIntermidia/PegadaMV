using MobiliVendas.Core.Contracts;
using MobiliVendas.Core.Domain.Commands.Results;
using Pegada.Core.ViewModels;
using Syncfusion.ListView.XForms;
using Syncfusion.ListView.XForms.Control.Helpers;
using Xamarin.Forms;
using Xamarin.Forms.Xaml;
using SegmentedControl = MobiliVendas.Core.CustomView.Controls.SegmentedControl.SegmentedControl;

namespace Pegada.Core.Views.Negocio
{
    [XamlCompilation(XamlCompilationOptions.Compile)]
    public partial class CadastroClientePage : ContentPage, ICadastroClientePage
    {
        // Posição da tabela de contatos (Margin 35, início em 492) e altura das linhas, em relação ao bloco de 1024.
        private const double TabelaX = 35;
        private const double TabelaY = 492;
        private const double TabelaLargura = 950;
        private const double AlturaLinha = 20;
        private const double AlturaMinimaTabela = 85;
        private const double FolgaAbaixoTabela = 9;
        private const double LarguraBloco = 1024;

        private ContatoCommandResult _contatoMenu;

        public CadastroClientePage()
        {
            InitializeComponent();
        }

        public View GetContent()
        {
            return this.Content;
        }

        public void SetBindingContext(object viewModel)
        {
            this.BindingContext = viewModel;
        }

        // Telas desenhadas para o iPad de 9,7": no iPad maior o bloco inteiro cresce na mesma proporção, sem cortar a
        // tabela de contatos, que fica com o que sobrar da altura. Nunca diminui.
        private void RaizCadastro_SizeChanged(object sender, System.EventArgs e)
        {
            if (RaizCadastro.Width <= 0 || RaizCadastro.Height <= 0)
                return;

            var fator = System.Math.Max(1, System.Math.Min(RaizCadastro.Width / LarguraBloco, RaizCadastro.Height / (TabelaY + AlturaMinimaTabela)));
            var altura = RaizCadastro.Height / fator;

            BlocoCadastro.Scale = fator;
            BlocoCadastro.TranslationX = (RaizCadastro.Width - LarguraBloco * fator) / 2;
            BlocoCadastro.HeightRequest = altura;
            TabelaContatos.HeightRequest = System.Math.Max(AlturaMinimaTabela, altura - TabelaY - FolgaAbaixoTabela);
        }

        // -longPress: (CadastroViewController, PegadaIOS): contato inativo não abre o menu. Windows ainda não tem essa opção.
        private void ListViewContato_ItemHolding(object sender, ItemHoldingEventArgs e)
        {
            if (Device.RuntimePlatform == Device.UWP || !(e.ItemData is ContatoCommandResult contato) || contato.IndExcluido == 1)
                return;

            _contatoMenu = contato;
            var lista = (SfListView)sender;

            // Linha tocada: índice do item na lista (e.Position é relativo à célula), descontando a rolagem.
            int indice = lista.DataSource?.DisplayItems?.IndexOf(contato) ?? -1;
            if (indice < 0 && lista.ItemsSource is System.Collections.IList itens) indice = itens.IndexOf(contato);
            if (indice < 0) indice = 0;
            double rolagem = lista.GetScrollView()?.ScrollY ?? 0;

            // Lista e menu estão em containers diferentes: tudo em coordenadas do BlocoCadastro.
            var posLista = PosicaoNoBloco(lista);
            var posMenu = PosicaoNoBloco(MenuContato);
            double topoLinha = posLista.Y + indice * AlturaLinha - rolagem - posMenu.Y;
            double baseLinha = topoLinha + AlturaLinha;
            double centroX = System.Math.Max(posLista.X + 80, System.Math.Min(posLista.X + lista.Width / 2, posLista.X + lista.Width - 80)) - posMenu.X;

            // Como o UIMenuController do PegadaIOS: acima da linha com a seta para baixo; sem espaço acima, abaixo
            // da linha com a seta para cima. Nunca em cima da própria linha.
            const double alturaBalao = 40, folgaSeta = 9;
            bool abreAcima = topoLinha - folgaSeta - alturaBalao >= 0;
            double balaoY = abreAcima ? topoLinha - folgaSeta - alturaBalao : baseLinha + folgaSeta;
            double setaY = abreAcima ? topoLinha - folgaSeta - 7 : baseLinha + folgaSeta - 7; // quadrado 14 girado: meia ponta fora do balão
            // Mostra ANTES de posicionar: com o AbsoluteLayout oculto, a troca de LayoutBounds não refaz o layout e o
            // menu reabria na posição do primeiro toque.
            MenuContato.IsVisible = true;
            AbsoluteLayout.SetLayoutBounds(BalaoMenuContato, new Rectangle(centroX - 80, balaoY, 160, alturaBalao));
            AbsoluteLayout.SetLayoutBounds(SetaMenuContato, new Rectangle(centroX - 7, setaY, 14, 14));
            MenuContato.ForceLayout();
        }

        private Point PosicaoNoBloco(VisualElement view)
        {
            double x = 0, y = 0;
            for (Element el = view; el is VisualElement v && el != BlocoCadastro; el = el.Parent)
            {
                x += v.X + v.TranslationX;
                y += v.Y + v.TranslationY;
            }
            return new Point(x, y);
        }

        private void FecharMenuContato_Tapped(object sender, System.EventArgs e)
        {
            MenuContato.IsVisible = false;
        }

        private void EditarContato_Tapped(object sender, System.EventArgs e)
        {
            MenuContato.IsVisible = false;
            (BindingContext as CadastroClientePageViewModel)?.EditarContato(_contatoMenu);
        }

        private void InativarContato_Tapped(object sender, System.EventArgs e)
        {
            MenuContato.IsVisible = false;
            (BindingContext as CadastroClientePageViewModel)?.InativarContato(_contatoMenu);
        }

        private void SegmentedControl_OnSegmentSelectedEndereco(object sender, SegmentedControl.SegmentSelectEventArgs e)
        {
            GridEnderecoPrincipal.IsVisible = e.NewValue == 0;
            GridEnderecoCobranca.IsVisible = e.NewValue == 1;
            GridEnderecoEntrega.IsVisible = e.NewValue == 2;
            GridDadosBancarios.IsVisible = e.NewValue == 3;
        }

        private void SegmentedControl_OnSegmentSelectedContato(object sender, SegmentedControl.SegmentSelectEventArgs e)
        {
            GridHeaderContato.IsVisible = e.NewValue == 0 || e.NewValue == 1;
            GridHeaderReferencia.IsVisible = e.NewValue == 2;

            ListViewContatos.IsVisible = e.NewValue == 0;
            ListViewContatosGrupo.IsVisible = e.NewValue == 1;
            ListViewReferencias.IsVisible = e.NewValue == 2;

            ButtonNovoContatoReferencia.Text = e.NewValue == 2
                ? new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("PegCadClienteBtnNovaReferencia")
                : new MobiliVendas.Core.Helpers.TranslateExtension().GetMessage("PegCadClienteBtnNovoContato");
        }
    }
}