using Rg.Plugins.Popup.Pages;
using Rg.Plugins.Popup.Services;
using System;
using System.Threading.Tasks;
using Xamarin.Forms;

namespace Pegada.Core.Views.Shared
{
    // Alerta no visual do UIAlertController, mas com a mensagem dentro de um ScrollView: usado quando o texto pode ser
    // longo (ex.: retorno da transmissão de vários carrinhos), que no alerta nativo fica cortado.
    public class MensagemRolavelPopup : PopupPage
    {
        private readonly TaskCompletionSource<bool> _fechou = new TaskCompletionSource<bool>();
        private readonly ScrollView _scroll;
        private readonly Label _mensagem;
        private readonly Frame _caixa;

        private MensagemRolavelPopup(string titulo, string mensagem, string textoBotao)
        {
            CloseWhenBackgroundIsClicked = false;
            BackgroundColor = Color.FromRgba(0, 0, 0, 0.4);

            var lblTitulo = new Label
            {
                Text = titulo,
                FontSize = 17,
                FontAttributes = FontAttributes.Bold,
                TextColor = Color.Black,
                HorizontalTextAlignment = TextAlignment.Center,
                IsVisible = !string.IsNullOrWhiteSpace(titulo),
                Margin = new Thickness(16, 20, 16, 4)
            };

            _mensagem = new Label
            {
                Text = mensagem,
                FontSize = 15,
                TextColor = Color.Black,
                HorizontalTextAlignment = TextAlignment.Center,
                Margin = new Thickness(16, 0, 16, 16)
            };

            _scroll = new ScrollView { Content = _mensagem };

            var btnOk = new Button
            {
                Text = textoBotao,
                FontSize = 17,
                TextColor = Color.FromHex("#007AFF"),
                BackgroundColor = Color.Transparent,
                HeightRequest = 50
            };
            btnOk.Clicked += async (s, e) => await FecharAsync();

            _caixa = new Frame
            {
                Padding = 0,
                CornerRadius = 14,
                HasShadow = false,
                IsClippedToBounds = true,
                BackgroundColor = Color.FromHex("#F2F2F2"),
                HorizontalOptions = LayoutOptions.Center,
                VerticalOptions = LayoutOptions.Center,
                WidthRequest = 400,
                Content = new StackLayout
                {
                    Spacing = 0,
                    Children =
                    {
                        lblTitulo,
                        _scroll,
                        new BoxView { HeightRequest = 1, BackgroundColor = Color.FromHex("#C8C8C8") },
                        btnOk
                    }
                }
            };

            Content = _caixa;
        }

        // A altura da área rolável acompanha o texto até no máximo 65% da tela; acima disso a mensagem rola.
        protected override void OnSizeAllocated(double width, double height)
        {
            base.OnSizeAllocated(width, height);
            if (width <= 0 || height <= 0)
                return;

            double largura = Math.Min(400, width - 40);
            _caixa.WidthRequest = largura;
            double alturaTexto = _mensagem.Measure(largura - 32, double.PositiveInfinity).Request.Height + 16;
            double alturaMaxima = height * 0.65;
            double alturaScroll = Math.Min(alturaTexto, alturaMaxima);
            if (Math.Abs(_scroll.HeightRequest - alturaScroll) > 0.5)
                _scroll.HeightRequest = alturaScroll;
        }

        protected override bool OnBackButtonPressed()
        {
            _ = FecharAsync();
            return true;
        }

        private async Task FecharAsync()
        {
            if (_fechou.Task.IsCompleted)
                return;
            await PopupNavigation.Instance.RemovePageAsync(this);
            _fechou.TrySetResult(true);
        }

        // Exibe e aguarda o OK, como o UserDialogs.AlertAsync.
        public static async Task ExibirAsync(string mensagem, string titulo = null, string textoBotao = "OK")
        {
            var popup = await Xamarin.Essentials.MainThread.InvokeOnMainThreadAsync(async () =>
            {
                var p = new MensagemRolavelPopup(titulo, mensagem, textoBotao);
                await PopupNavigation.Instance.PushAsync(p);
                return p;
            });
            await popup._fechou.Task;
        }
    }
}
