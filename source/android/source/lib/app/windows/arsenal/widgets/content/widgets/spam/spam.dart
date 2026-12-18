// Arsenal window - Content - Spam

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/settings/settings.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/settings/settings.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/menus/choose/choose.dart';
import 'package:linette/app/menus/choose/widgets/choice/choice.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/action.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/widgets/choiceactivity/choiceactivity.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/instruction/instruction.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/separator/separator.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/switchtitle/switchtitle.dart';



class Spam extends HookConsumerWidget {

  const Spam ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final bool isSpamEnabled = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.isSpamEnabled ?? false));

    final int action_1_SelectedOption = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.spamLetterType.index ?? 0));
    final int action_2_SelectedOption = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.spamLetterTemplate.index ?? 0));
    final int action_3_SelectedOption = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.spamLetterSendingMethod.index ?? 0));

    final SettingsNotifier settingsNotifier = ref.read (settingsProvider.notifier);


    void onPressSwitch () {

      settingsNotifier.apply ((s) => s.copyWith (isSpamEnabled: !s.isSpamEnabled));

    }


    final List <String> action_1_Options = [
      context.texts.windowArsenalBodySectionsSpamAction_1_2_1,
      context.texts.windowArsenalBodySectionsSpamAction_1_2_2
    ];

    final List <String> action_2_Options = [
      context.texts.windowArsenalBodySectionsSpamAction_2_2_1,
      context.texts.windowArsenalBodySectionsSpamAction_2_2_2
    ];

    final List <String> action_3_Options = [
      context.texts.windowArsenalBodySectionsSpamAction_3_2_1,
      context.texts.windowArsenalBodySectionsSpamAction_3_2_2
    ];


    void selectOption_1 (int index) {

      settingsNotifier.apply ((s) => s.copyWith (spamLetterType: SpamLetterType.values [index]));

    }

    void selectOption_2 (int index) {

      settingsNotifier.apply ((s) => s.copyWith (spamLetterTemplate: SpamLetterTemplate.values [index]));

    }

    void selectOption_3 (int index) {

      settingsNotifier.apply ((s) => s.copyWith (spamLetterSendingMethod: SpamLetterSendingMethod.values [index]));

    }


    final GlobalKey action_1_Key = useMemoized (() => GlobalKey ());
    final GlobalKey action_2_Key = useMemoized (() => GlobalKey ());
    final GlobalKey action_3_Key = useMemoized (() => GlobalKey ());


    Future <void> onPressChoice (void Function (int) select, int index) async {

      await Future.delayed (const Duration (milliseconds: 80));


      select (index);


      if (context.mounted) {

        context.methods.navigateBack (context);

      }

    }


    Future <void> onPressAction (GlobalKey key, List <String> options, int selectedOption, void Function (int) select) async {

      final BuildContext? activityContext = key.currentContext;


      if (activityContext == null) {

        return;

      }


      await Future.delayed (const Duration (milliseconds: 80));


      if (!activityContext.mounted) {

        return;

      }


      await activityContext.methods.openMenu (
        activityContext,
        ref,
        menu: ChooseMenu ([
          for (int index = 0; index < options.length; index++) (
            Choice (
              options [index],
              onPress: () => onPressChoice (select, index),
              isChosen: index == selectedOption
            )
          )
        ]),
        offsetStartPoint: Alignment.topRight
      );

    }


    return (

      Column (
        spacing: 8 * 1.5,
        children: [
          SwitchTitle (
            context.texts.windowArsenalBodySectionsSpamTitle,
            switchValue: isSpamEnabled,
            onPress: onPressSwitch
          ),
          Instruction (context.texts.windowArsenalBodySectionsSpamInstruction),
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
                context.texts.windowArsenalBodySectionsSpamAction_1_1,
                onPress: () => onPressAction (action_1_Key, action_1_Options, action_1_SelectedOption, selectOption_1),
                activity: ChoiceActivity (
                  action_1_Options [action_1_SelectedOption],
                  key: action_1_Key,
                  menu: ChooseMenu ([
                    for (int index = 0; index < action_1_Options.length; index++) (
                      Choice (
                        action_1_Options [index],
                        onPress: () => onPressChoice (selectOption_1, index),
                        isChosen: index == action_1_SelectedOption
                      )
                    )
                  ])
                )
              ),
              ActionComponent (
                context.texts.windowArsenalBodySectionsSpamAction_2_1,
                onPress: () => onPressAction (action_2_Key, action_2_Options, action_2_SelectedOption, selectOption_2),
                activity: ChoiceActivity (
                  action_2_Options [action_2_SelectedOption],
                  key: action_2_Key,
                  menu: ChooseMenu ([
                    for (int index = 0; index < action_2_Options.length; index++) (
                      Choice (
                        action_2_Options [index],
                        onPress: () => onPressChoice (selectOption_2, index),
                        isChosen: index == action_2_SelectedOption
                      )
                    )
                  ])
                )
              ),
              ActionComponent (
                context.texts.windowArsenalBodySectionsSpamAction_3_1,
                onPress: () => onPressAction (action_3_Key, action_3_Options, action_3_SelectedOption, selectOption_3),
                activity: ChoiceActivity (
                  action_3_Options [action_3_SelectedOption],
                  key: action_3_Key,
                  menu: ChooseMenu ([
                    for (int index = 0; index < action_3_Options.length; index++) (
                      Choice (
                        action_3_Options [index],
                        onPress: () => onPressChoice (selectOption_3, index),
                        isChosen: index == action_3_SelectedOption
                      )
                    )
                  ])
                )
              )
            ]
          )
        ]
      )

    );

  }

}