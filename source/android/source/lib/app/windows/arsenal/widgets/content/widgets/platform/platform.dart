// Arsenal window - Content - Platform

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/settings/settings.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/instruction/instruction.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/switchtitle/switchtitle.dart';



class Platform extends ConsumerWidget {

  const Platform ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final SettingsNotifier settingsNotifier = ref.read (settingsProvider.notifier);

    final bool isPlatformEnabled = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.isPlatformEnabled ?? false));


    void onPressSwitch () {

      settingsNotifier.apply ((s) => s.copyWith (isPlatformEnabled: !s.isPlatformEnabled));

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
          Instruction (context.texts.windowArsenalBodySectionsPlatformInstruction)
        ]
      )

    );

  }

}