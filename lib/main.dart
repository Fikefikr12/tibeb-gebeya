// import 'package:ecommerce_frontend/core/l10n/generated/app_localizations.dart';
import 'package:ecommerce_frontend/core/l10n/l10n.dart';
import 'package:ecommerce_frontend/core/service/product_service.dart';
import 'package:ecommerce_frontend/core/service/user_service.dart';
import 'package:ecommerce_frontend/features/login/bloc/login_bloc.dart';
import 'package:ecommerce_frontend/features/onbording/bloc/onbording_bloc.dart';
import 'package:ecommerce_frontend/features/settings/bloc/settings_bloc.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_bloc.dart';
import 'package:ecommerce_frontend/features/shope/view/checkout/payment_status_page.dart';
// import 'package:ecommerce_frontend/features/shope/view/address/Widgets/pick_location_page.dart';
import 'package:ecommerce_frontend/features/signup/view/verify_email_page.dart';
import 'package:ecommerce_frontend/features/splash/view/splass_screen.dart';
import 'package:ecommerce_frontend/firebase_options.dart';
import 'package:firebase_authentication/firebase_authentication.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:toastification/toastification.dart';

class OromoMaterialLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const OromoMaterialLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'om';

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      GlobalMaterialLocalizations.delegate.load(const Locale('en'));

  @override
  bool shouldReload(OromoMaterialLocalizationsDelegate old) => false;
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  Get.put(AuthenticationRepository());

  final productService = ProductService();
  final userService = UserService();

  runApp(App(productService: productService, userService: userService));
}

class App extends StatelessWidget {
  final ProductService productService;
  final UserService userService;

  const App({
    super.key,
    required this.productService,
    required this.userService,
  });
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<OnbordingBloc>(create: (_) => OnbordingBloc()),
        BlocProvider<LoginBloc>(create: (_) => LoginBloc()),
        BlocProvider<ShopeBloc>(
          create: (_) => ShopeBloc(productService, userService),
        ),
        BlocProvider(create: (_) => SettingsBloc()),
      ],
      child: ToastificationWrapper(
        child: BlocBuilder<SettingsBloc, SettingsState>(
          builder: (context, state) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Flutter node ecommerce app',
              theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              ),
              locale: state.locale,
              supportedLocales: L10n.supportedLocales,
              localizationsDelegates: [
                AppLocalizations.delegate,
                const OromoMaterialLocalizationsDelegate(),
                ...AppLocalizations.localizationsDelegates.skip(1),
              ],
              routes: {"/verify-email": (context) => VerifyEmailPage()},
              onGenerateRoute: (settings) {
                final uri = Uri.tryParse(settings.name ?? '');
                if (uri?.path == '/payment/status') {
                  return MaterialPageRoute<void>(
                    settings: settings,
                    builder: (_) => PaymentStatusPage(
                      txRef: uri!.queryParameters['tx_ref'] ??
                          uri.queryParameters['txRef'] ??
                          '',
                    ),
                  );
                }
                return null;
              },
              home: const SplashScreen(), // 👈 First screen
            );
          },
        ),
      ),
    );
  }
}
//    tibebe@gmail.com             @F1212

// melkuna asamro ende welo feres 5 kifl new eskezare dress
// medlote tsdk kits =2 ,wedeladite amlak  , masiyas , gubayate betekrsityan ,ahati dngl ..... @nuhamin_yz4
//ortodox =.....yeabue shinoda metshaf,  https://www.tiktok.com/@hana21.29/video/7699879344621096193?is_from_webapp=1&sender_device=pc
