// Arsenal window - Content - Bypass

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/settings/settings.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/pages/saved/saved.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/action.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/widgets/linkactivity/linkactivity.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/widgets/switchactivity/switchactivity.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/widgets/transitionactivity/transitionactivity.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/instruction/instruction.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/separator/separator.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/switchtitle/switchtitle.dart';



class Bypass extends ConsumerWidget {

  const Bypass ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final SettingsNotifier settingsNotifier = ref.read (settingsProvider.notifier);

    final bool isBypassEnabled = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.isBypassEnabled ?? false));
    final bool doAutoDeleteBadConnections = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.doAutoDeleteBadConnections ?? false));
    final bool doAutoStartOnLaunch = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.doAutoStartOnLaunch ?? false));


    void onPressSwitch () {

      settingsNotifier.apply ((s) => s.copyWith (isBypassEnabled: !s.isBypassEnabled));

    }


    void action_1_OnPress () async {

      final BuildContext contextRoot = Navigator.of(context, rootNavigator: true).context;


      context.methods.freeze (ref);

      context.methods.navigateBack (context);


      await Future.delayed (const Duration (milliseconds: 300));


      if (!contextRoot.mounted) {

        return;

      }


      contextRoot.methods.navigateTo (contextRoot, SavedPage.address);

    }


    void action_2_OnPress () {

      return;

    }


    void action_3_OnPress () {

      return;

    }


    void action_4_OnPress () {

      settingsNotifier.apply ((s) => s.copyWith (doAutoDeleteBadConnections: !s.doAutoDeleteBadConnections));

    }


    void action_5_OnPress () {

      settingsNotifier.apply ((s) => s.copyWith (doAutoStartOnLaunch: !s.doAutoStartOnLaunch));

    }


    return (

      Column (
        spacing: 8 * 1.5,
        children: [
          SwitchTitle (
            context.texts.windowArsenalBodySectionsBypassTitle,
            switchValue: isBypassEnabled,
            onPress: onPressSwitch
          ),
          Instruction (context.texts.windowArsenalBodySectionsBypassInstruction),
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
                context.texts.windowArsenalBodySectionsBypassAction_1,
                onPress: action_1_OnPress,
                activity: const TransitionActivity ()
              ),
              ActionComponent (
                context.texts.windowArsenalBodySectionsBypassAction_2,
                onPress: action_2_OnPress,
                activity: const LinkActivity ()
              ),
              ActionComponent (
                context.texts.windowArsenalBodySectionsBypassAction_3,
                onPress: action_3_OnPress,
                activity: const LinkActivity ()
              ),
              ActionComponent (
                context.texts.windowArsenalBodySectionsBypassAction_4,
                onPress: action_4_OnPress,
                activity: SwitchActivity (doAutoDeleteBadConnections)
              ),
              ActionComponent (
                context.texts.windowArsenalBodySectionsBypassAction_5,
                onPress: action_5_OnPress,
                activity: SwitchActivity (doAutoStartOnLaunch)
              )
            ]
          )
        ]
      )

    );

  }

}