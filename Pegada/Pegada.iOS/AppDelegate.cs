using Foundation;
using UIKit;
using Prism;
using Prism.Ioc;
using MobiliVendas.Core.Lib.IOS;
using CarouselView.FormsPlugin.iOS;
using MobiliVendas.Core.Lib.IOS.Sqlite;
using MobiliVendas.Core.Lib.IOS.Services;
using Pegada.Core;
using MobiliVendas.Core.Infra.DataContext;
using MobiliVendas.Core.Services.Contracts;
using Syncfusion.ListView.XForms.iOS;
using Syncfusion.XForms.iOS.Buttons;
using Syncfusion.XForms.iOS.Border;
using Syncfusion.SfNumericTextBox.XForms.iOS;
using Syncfusion.SfCalendar.XForms.iOS;

namespace Pegada.iOS
{
    // The UIApplicationDelegate for the application. This class is responsible for launching the 
    // User Interface of the application, as well as listening (and optionally responding) to 
    // application events from iOS.
    [Register("AppDelegate")]
    public partial class AppDelegate : global::Xamarin.Forms.Platform.iOS.FormsApplicationDelegate
    {
        //
        // This method is invoked when the application has loaded and is ready to run. In this 
        // method you should instantiate the window, load the UI into it and then make the window
        // visible.
        //
        // You have 17 seconds to return from this method, or iOS will terminate your application.
        //
        public override bool FinishedLaunching(UIApplication app, NSDictionary options)
        {
            global::Xamarin.Forms.Forms.Init();
            new SfNumericTextBoxRenderer();
            InitPlugins();

            //var r = new GridViewRenderer();
            Syncfusion.SfDataGrid.XForms.iOS.SfDataGridRenderer.Init();
            LoadApplication(new App(new iOSInitializer()));
            NSTimer.CreateRepeatingScheduledTimer(2, t => {
                var sb = new System.Text.StringBuilder("TMPJAN main=" + Xamarin.Forms.Application.Current.MainPage?.GetType().Name + " modais=" + Xamarin.Forms.Application.Current.MainPage?.Navigation.ModalStack.Count);
                foreach (var w in UIApplication.SharedApplication.Windows) {
                    sb.Append(" | W key=" + w.IsKeyWindow + " hid=" + w.Hidden + " subs=" + string.Join(",", System.Linq.Enumerable.Select(w.Subviews, x => x.Class.Name + "#" + x.Handle)));
                    var vc = w.RootViewController;
                    while (vc != null) { sb.Append(" vc:" + vc.Class.Name + "#" + vc.Handle + " inwin=" + (vc.ViewIfLoaded?.Window != null)); vc = vc.PresentedViewController; }
                }
                System.Console.WriteLine(sb.ToString());
            });

            return base.FinishedLaunching(app, options);
        }

        // Aviso de pouca memória do iOS: solta as fotos decodificadas e devolve o heap gerenciado antes que a
        // próxima alocação grande (consulta do catálogo/filtros) falhe com OutOfMemoryException ou o iOS mate o app.
        // Sem base: método opcional do UIApplicationDelegate (o base lança exceção no Xamarin.iOS).
        public override void ReceiveMemoryWarning(UIApplication application)
        {
            FFImageLoading.ImageService.Instance.InvalidateMemoryCache();
            System.GC.Collect();
        }

        public void InitPlugins(){
            ZXing.Net.Mobile.Forms.iOS.Platform.Init();
            global::Xamarin.FormsMaps.Init();
            CarouselViewRenderer.Init();
            FFImageLoading.Forms.Platform.CachedImageRenderer.Init();
            // Sem limite o cache de imagens decodificadas crescia a cada modelo navegado no catálogo/combinações
            // (fotos vêm de stream, sem reaproveitamento) até o iOS matar o app por falta de memória.
            FFImageLoading.ImageService.Instance.Initialize(new FFImageLoading.Config.Configuration
            {
                MaxMemoryCacheSize = 64 * 1024 * 1024,
                ClearMemoryCacheOnOutOfMemory = true
            });
            Rg.Plugins.Popup.Popup.Init();
            Flex.FlexButton.Init();
            SfListViewRenderer.Init();            
            new Syncfusion.XForms.iOS.ComboBox.SfComboBoxRenderer();
            SfButtonRenderer.Init();
            SfBorderRenderer.Init();
            SfCalendarRenderer.Init();
        }

    }

    public class iOSInitializer : IPlatformInitializer
    {
        public void RegisterTypes(IContainerRegistry containerRegistry)
        {
            containerRegistry.RegisterSingleton(typeof(ISqliteConnection), typeof(SQLiteDbconnection));
            containerRegistry.Register(typeof(IDeviceInformation), typeof(DeviceInformation));
            containerRegistry.Register(typeof(IPrintService), typeof(PrintService));
        }
    }
}
