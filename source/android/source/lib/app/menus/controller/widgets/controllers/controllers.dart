// Controller menu - Controllers

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/settings/settings.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/windows/arsenal/arsenal.dart';
import 'package:linette/app/windows/arsenal/models/tab/tab.dart';
import 'widgets/controller/controller.dart';



class Controllers extends ConsumerWidget {

  const Controllers ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final SettingsNotifier settingsNotifier = ref.read (settingsProvider.notifier);

    final bool isBypassEnabled = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.isBypassEnabled ?? false));
    final bool isPlatformEnabled = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.isPlatformEnabled ?? false));
    final bool isExchangeEnabled = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.isExchangeEnabled ?? false));
    final bool isDecentralizationEnabled = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.isDecentralizationEnabled ?? false));
    final bool isSpamEnabled = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.isSpamEnabled ?? false));


    Future <void> switchToArsenalWindow (ArsenalWindowTab tab) async {

      final BuildContext contextRoot = Navigator.of(context, rootNavigator: true).context;

      final ProviderContainer container = ProviderScope.containerOf (contextRoot);


      context.methods.navigateBack (context);


      await contextRoot.methods.openWindow (
        contextRoot,
        container,
        window: ArsenalWindow (
          tab: tab
        )
      );

    }


    void onPressText_1 () {

      switchToArsenalWindow (ArsenalWindowTab.bypass);

    }

    void onPressText_2 () {

      switchToArsenalWindow (ArsenalWindowTab.platform);

    }

    void onPressText_3 () {

      switchToArsenalWindow (ArsenalWindowTab.exchange);

    }

    void onPressText_4 () {

      switchToArsenalWindow (ArsenalWindowTab.decentralization);

    }

    void onPressText_5 () {

      switchToArsenalWindow (ArsenalWindowTab.spam);

    }


    void onPressSwitch_1 () {

      settingsNotifier.apply ((s) => s.copyWith (isBypassEnabled: !s.isBypassEnabled));

    }

    void onPressSwitch_2 () {

      settingsNotifier.apply ((s) => s.copyWith (isPlatformEnabled: !s.isPlatformEnabled));

    }

    void onPressSwitch_3 () {

      settingsNotifier.apply ((s) => s.copyWith (isExchangeEnabled: !s.isExchangeEnabled));

    }

    void onPressSwitch_4 () {

      settingsNotifier.apply ((s) => s.copyWith (isDecentralizationEnabled: !s.isDecentralizationEnabled));

    }

    void onPressSwitch_5 () {

      settingsNotifier.apply ((s) => s.copyWith (isSpamEnabled: !s.isSpamEnabled));

    }


    return (

      Column (
        spacing: 8,
        children: [
          Controller (
            context.texts.menuControllerController_1,
            switchValue: isBypassEnabled,
            onPressText: onPressText_1,
            onPressSwitch: onPressSwitch_1
          ),
          Controller (
            context.texts.menuControllerController_2,
            switchValue: isPlatformEnabled,
            onPressText: onPressText_2,
            onPressSwitch: onPressSwitch_2
          ),
          Controller (
            context.texts.menuControllerController_3,
            switchValue: isExchangeEnabled,
            onPressText: onPressText_3,
            onPressSwitch: onPressSwitch_3
          ),
          Controller (
            context.texts.menuControllerController_4,
            switchValue: isDecentralizationEnabled,
            onPressText: onPressText_4,
            onPressSwitch: onPressSwitch_4
          ),
          Controller (
            context.texts.menuControllerController_5,
            switchValue: isSpamEnabled,
            onPressText: onPressText_5,
            onPressSwitch: onPressSwitch_5
          )
        ]
      )

    );

  }

}