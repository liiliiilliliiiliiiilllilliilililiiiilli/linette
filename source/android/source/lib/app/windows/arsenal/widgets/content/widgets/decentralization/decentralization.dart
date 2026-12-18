// Arsenal window - Content - Decentralization

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/settings/settings.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/instruction/instruction.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/switchtitle/switchtitle.dart';



class Decentralization extends ConsumerWidget {

  const Decentralization ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final SettingsNotifier settingsNotifier = ref.read (settingsProvider.notifier);

    final bool isDecentralizationEnabled = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.isDecentralizationEnabled ?? false));


    void onPressSwitch () {

      settingsNotifier.apply ((s) => s.copyWith (isDecentralizationEnabled: !s.isDecentralizationEnabled));

    }


    return (

      Column (
        spacing: 8 * 1.5,
        children: [
          SwitchTitle (
            context.texts.windowArsenalBodySectionsDecentralizationTitle,
            switchValue: isDecentralizationEnabled,
            onPress: onPressSwitch
          ),
          Instruction (context.texts.windowArsenalBodySectionsDecentralizationInstruction)
        ]
      )

    );

  }

}