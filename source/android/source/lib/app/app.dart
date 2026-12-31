// Root widget

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'package:linette/app/providers/locale/locale.dart';
import 'package:linette/app/providers/settings/settings.dart';
import 'package:linette/app/providers/theme/theme.dart';
import 'package:linette/app/providers/welcome/welcome.dart';
import 'package:linette/app/localizations/generated/l10n.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/settings/settings.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/pages/control/control.dart';
import 'package:linette/app/pages/decentralization/decentralization.dart';
import 'package:linette/app/pages/exchange/exchange.dart';
import 'package:linette/app/pages/home/home.dart';
import 'package:linette/app/pages/published/published.dart';
import 'package:linette/app/pages/results/results.dart';
import 'package:linette/app/pages/saved/saved.dart';
import 'package:linette/app/pages/spam/spam.dart';
import 'package:linette/app/pages/welcome/welcome.dart';
import 'package:linette/app/windows/noconnection/noconnection.dart';
import 'package:linette/app/widgets/multitouchblocker/multitouchblocker.dart';



class App extends HookConsumerWidget {

  const App ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final String? localeState = ref.watch(localeProvider).valueOrNull;
    final AppTheme? themeState = ref.watch(themeProvider).valueOrNull;
    final bool? welcomeState = ref.watch(welcomeProvider).valueOrNull;
    final bool isSettingsReady = ref.watch (settingsProvider.select ((s) => s.hasValue));


    final GlobalKey <NavigatorState> navigatorKey = useMemoized (() => GlobalKey <NavigatorState> ());


    // Автозапуск подключения при холодном старте (после экрана приветствия):

    useEffect (() {

      if (!isSettingsReady) {

        return null;

      }


      if (welcomeState != true) {

        return null;

      }


      final AppSettings? settings = ref.read(settingsProvider).valueOrNull;


      if (settings != null) {

        WidgetsBinding.instance.addPostFrameCallback ((_) {

          final ConnectionNotifier connectionNotifier = ref.read (connectionProvider.notifier);


          connectionNotifier.tryAutoStart (
            enabled: settings.doAutoStartOnLaunch,
            onNoInternet: () {

              final BuildContext? navContext = navigatorKey.currentContext;


              if ((navContext == null) || !navContext.mounted) {

                return;

              }


              final ProviderContainer container = ProviderScope.containerOf (navContext);


              navContext.methods.openWindow (
                navContext,
                container,
                window: const NoConnectionWindow (
                  isConnectionAutomatic: true
                )
              );

            }
          );

        });

      }


      return null;

    }, [isSettingsReady, welcomeState]);


    // Остановка, пока не инициализируются все глобальные состояния:

    if ((localeState == null) || (themeState == null) || (welcomeState == null) || !isSettingsReady) {

      return const SizedBox.shrink ();

    }


    // Установка страниц:

    final Map <String, Widget Function (BuildContext)> routes = {
      ControlPage.address: (context) => const ControlPage (),
      DecentralizationPage.address: (context) => const DecentralizationPage (),
      ExchangePage.address: (context) => const ExchangePage (),
      HomePage.address: (context) => const HomePage (),
      PublishedPage.address: (context) => const PublishedPage (),
      ResultsPage.address: (context) => const ResultsPage (),
      SavedPage.address: (context) => const SavedPage (),
      SpamPage.address: (context) => const SpamPage (),
      WelcomePage.address: (context) => const WelcomePage ()
    };


    // Определение глобальных обьектов в зависимости от глобальных состояний:

    final AppColors appColors;
    final AppIcons appIcons;
    final Brightness appBrightness;
    final Widget appStartPage;


    switch (themeState) {  // Цвета, иконки и цветовой системный акцент от состояния темы

      case AppTheme.darkGreenRegular:

        appColors = AppColors.darkGreen;
        appIcons = AppIcons.darkGreenRegular;
        appBrightness = Brightness.dark;

        break;

      case AppTheme.lightGreenRegular:

        appColors = AppColors.lightGreen;
        appIcons = AppIcons.lightGreenRegular;
        appBrightness = Brightness.light;

        break;

      case AppTheme.darkGreenHalloween:

        appColors = AppColors.darkGreen;
        appIcons = AppIcons.darkGreenHalloween;
        appBrightness = Brightness.dark;

        break;

      case AppTheme.lightGreenHalloween:

        appColors = AppColors.lightGreen;
        appIcons = AppIcons.lightGreenHalloween;
        appBrightness = Brightness.light;

        break;

      case AppTheme.darkGreenNewYear:

        appColors = AppColors.darkGreen;
        appIcons = AppIcons.darkGreenNewYear;
        appBrightness = Brightness.dark;

        break;

      case AppTheme.lightGreenNewYear:

        appColors = AppColors.lightGreen;
        appIcons = AppIcons.lightGreenNewYear;
        appBrightness = Brightness.light;

        break;

      case AppTheme.darkGreenValentine:

        appColors = AppColors.darkGreen;
        appIcons = AppIcons.darkGreenValentine;
        appBrightness = Brightness.dark;

        break;

      case AppTheme.lightGreenValentine:

        appColors = AppColors.lightGreen;
        appIcons = AppIcons.lightGreenValentine;
        appBrightness = Brightness.light;

        break;

      case AppTheme.darkGreenEaster:

        appColors = AppColors.darkGreen;
        appIcons = AppIcons.darkGreenEaster;
        appBrightness = Brightness.dark;

        break;

      case AppTheme.lightGreenEaster:

        appColors = AppColors.lightGreen;
        appIcons = AppIcons.lightGreenEaster;
        appBrightness = Brightness.light;

        break;

    }


    switch (welcomeState) {  // Начальная страница от состояния приветствия

      case false:

        appStartPage = const WelcomePage ();

        break;

      case true:

        appStartPage = const HomePage ();

        break;

    }


    // Предзагрузка картинок, блокировка мультитача:

    Widget builder (BuildContext context, Widget? child) {

      return (

        HookBuilder (
          builder: (contextInner) {

            useEffect (() {

              final AppMethods methods = contextInner.methods;


              methods.preloadImages(contextInner, AppIconsPalette.all).whenComplete(() {

                if (contextInner.mounted) {

                  // Освобождение сплэш-экрана после прогрузки всех ресурсов приложения:

                  methods.releaseSplashScreen ();

                }

              });


              return null;

            }, const []);


            return (

              MultitouchBlocker (
                child: Stack (
                  fit: StackFit.expand,
                  children: [
                    child ?? const SizedBox (),
                    Consumer (
                      builder: (BuildContext contextVeil, WidgetRef refVeil, Widget? _) {
                        final bool veil = refVeil.watch (localeVeilProvider);
                        final double opacity = veil
                          ? 1
                          : 0;
                        return (
                          IgnorePointer (
                            ignoring: !veil,
                            child: AnimatedOpacity (
                              duration: localeVeilDuration,
                              curve: Curves.easeOut,
                              opacity: opacity,
                              child: ColoredBox (
                                color: appColors.veil
                              )
                            )
                          )
                        );
                      }
                    )
                  ]
                )
              )

            );

          }
        )

      );

    }


    return (

      MaterialApp (
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        onGenerateTitle: (context) => context.texts.appTitle,
        theme: ThemeData (
          pageTransitionsTheme: PageTransitionsTheme (
            builders: {
              TargetPlatform.android: FadeForwardsPageTransitionsBuilder (
                backgroundColor: appColors.bodyBack
              )
            }
          ),
          brightness: appBrightness,
          appBarTheme: const AppBarTheme (  // Отключение автоматического изменения цвета app bar при прокрутках
            elevation: 0,
            scrolledUnderElevation: 0,
            surfaceTintColor: Colors.transparent
          ),
          extensions: [
            appColors,
            appIcons
          ]
        ),
        localizationsDelegates: const [
          Texts.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate
        ],
        supportedLocales: Texts.delegate.supportedLocales,
        locale: Locale (localeState),
        routes: routes,
        home: appStartPage,
        builder: builder
      )

    );

  }

}