// Arsenal window - Content - Platform

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/settings/settings.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/action.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/widgets/switchactivity/switchactivity.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/instruction/instruction.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/separator/separator.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/switchtitle/switchtitle.dart';



class Platform extends ConsumerWidget {

  const Platform ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final SettingsNotifier settingsNotifier = ref.read (settingsProvider.notifier);

    final bool isPlatformEnabled = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.isPlatformEnabled ?? false));
    final bool doAutoSaveUsedConnections = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.doAutoSaveUsedConnections ?? false));
    final bool doAutoDeleteBadConnections = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.doAutoDeleteBadConnections ?? false));
    final bool doAutoTogglePlatform = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.doAutoTogglePlatform ?? false));


    void onPressSwitch () {

      settingsNotifier.apply ((s) => s.copyWith (isPlatformEnabled: !s.isPlatformEnabled));

    }


    void action_1_OnPress () {

      settingsNotifier.apply ((s) => s.copyWith (doAutoSaveUsedConnections: !s.doAutoSaveUsedConnections));

    }


    void action_2_OnPress () {

      settingsNotifier.apply ((s) => s.copyWith (doAutoDeleteBadConnections: !s.doAutoDeleteBadConnections));

    }


    void action_3_OnPress () {

      settingsNotifier.apply ((s) => s.copyWith (doAutoTogglePlatform: !s.doAutoTogglePlatform));

    }


    return (

      Column (
        spacing: 8 * 1.5,
        children: [
          SwitchTitle (
            context.texts.windowArsenalBodySectionsPlatformTitle,
            switchValue: isPlatformEnabled,
            onPress: onPressSwitch
          ),
          Instruction (context.texts.windowArsenalBodySectionsPlatformInstruction),
          const Padding (
            padding: EdgeInsets.symmetric (
              vertical: 8
            ),
            child: Separator ()
          ),
          Column (
            spacing: 8 * 2.75,
            children: [
              ActionComponent (
                context.texts.windowArsenalBodySectionsPlatformAction_1,
                onPress: action_1_OnPress,
                activity: SwitchActivity (doAutoSaveUsedConnections)
              ),
              ActionComponent (
                context.texts.windowArsenalBodySectionsPlatformAction_2,
                onPress: action_2_OnPress,
                activity: SwitchActivity (doAutoDeleteBadConnections)
              ),
              ActionComponent (
                context.texts.windowArsenalBodySectionsPlatformAction_3,
                onPress: action_3_OnPress,
                activity: SwitchActivity (doAutoTogglePlatform)
              )
            ]
          )
        ]
      )

    );

  }

}