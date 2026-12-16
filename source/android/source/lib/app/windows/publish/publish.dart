// Publish window

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/menus/choose/choose.dart';
import 'package:linette/app/menus/choose/widgets/choice/choice.dart';
import 'package:linette/app/widgets/textfield/textfield.dart';
import 'package:linette/app/widgets/window/window.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/action.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/widgets/choiceactivity/choiceactivity.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/widgets/linkactivity/linkactivity.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/separator/separator.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/title/title.dart';
import 'package:linette/app/widgets/window/widgets/bottom/models/action/action.dart';



class PublishWindow extends HookConsumerWidget {

  const PublishWindow ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ValueNotifier <bool> actionRightIsActive = useState (false);


    final List <String> action_1_2_Options = [
      context.texts.windowPublicationBodyAction_1_2_1,
      context.texts.windowPublicationBodyAction_1_2_2
    ];

    final List <String> action_1_3_Options = [
      context.texts.windowPublicationBodyAction_1_3_1,
      context.texts.windowPublicationBodyAction_1_3_2,
      context.texts.windowPublicationBodyAction_1_3_3
    ];

    final List <String> action_2_1_Options = [
      context.texts.windowPublicationBodyAction_2_1_1,
      context.texts.windowPublicationBodyAction_2_1_2,
      context.texts.windowPublicationBodyAction_2_1_3
    ];

    final List <String> action_2_2_Options = [
      context.texts.windowPublicationBodyAction_2_2_1,
      context.texts.windowPublicationBodyAction_2_2_2,
      context.texts.windowPublicationBodyAction_2_2_3
    ];


    final ValueNotifier <int> action_1_2_SelectedOption = useState (0);
    final ValueNotifier <int> action_1_3_SelectedOption = useState (0);
    final ValueNotifier <int> action_2_1_SelectedOption = useState (0);
    final ValueNotifier <int> action_2_2_SelectedOption = useState (0);


    final GlobalKey action_1_2_Key = useMemoized (() => GlobalKey ());
    final GlobalKey action_1_3_Key = useMemoized (() => GlobalKey ());
    final GlobalKey action_2_1_Key = useMemoized (() => GlobalKey ());
    final GlobalKey action_2_2_Key = useMemoized (() => GlobalKey ());


    void onPressAction_1 () {

      return;

    }


    Future <void> onPressChoice (ValueNotifier <int> selectedOption, int index) async {

      await Future.delayed (const Duration (milliseconds: 80));


      selectedOption.value = index;


      if (context.mounted) {

        context.methods.navigateBack (context);

      }

    }


    Future <void> onPressAction (GlobalKey key, List <String> options, ValueNotifier <int> selectedOption) async {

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
              onPress: () => onPressChoice (selectedOption, index),
              isChosen: index == selectedOption.value
            )
          )
        ]),
        offsetStartPoint: Alignment.topRight
      );

    }


    void onPressWindowActionLeft () {

      context.methods.freeze (ref);

      context.methods.navigateBack (context);

    }


    void onPressWindowActionRight () {

      context.methods.freeze (ref);

      context.methods.navigateBack (context);

    }


    final ActionCharacterModel colorWindowActionRight = !actionRightIsActive.value
      ? ActionCharacterModel.disabled
      : ActionCharacterModel.regular;


    return (

      Window (
        width: 340,
        isExpanded: true,
        title: context.texts.windowPublicationTitle,
        body: SingleChildScrollView (
          padding: const EdgeInsets.symmetric (
            horizontal: 20,
            vertical: 14
          ),
          child: Column (
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitleComponent (context.texts.windowPublicationBodyTitle_1),
              const SizedBox (
                height: 24
              ),
              ActionComponent (
                context.texts.windowPublicationBodyAction_1_1,
                onPress: onPressAction_1,
                activity: const LinkActivity ()
              ),
              const SizedBox (
                height: 8 * 2.75
              ),
              ActionComponent (
                context.texts.windowPublicationBodyAction_1_2,
                onPress: () => onPressAction (action_1_2_Key, action_1_2_Options, action_1_2_SelectedOption),
                activity: ChoiceActivity (
                  action_1_2_Options [action_1_2_SelectedOption.value],
                  key: action_1_2_Key,
                  menu: ChooseMenu ([
                    for (int index = 0; index < action_1_2_Options.length; index++) (
                      Choice (
                        action_1_2_Options [index],
                        onPress: () => onPressChoice (action_1_2_SelectedOption, index),
                        isChosen: index == action_1_2_SelectedOption.value
                      )
                    )
                  ])
                )
              ),
              const SizedBox (
                height: 8 * 2.75
              ),
              ActionComponent (
                context.texts.windowPublicationBodyAction_1_3,
                onPress: () => onPressAction (action_1_3_Key, action_1_3_Options, action_1_3_SelectedOption),
                activity: ChoiceActivity (
                  action_1_3_Options [action_1_3_SelectedOption.value],
                  key: action_1_3_Key,
                  menu: ChooseMenu ([
                    for (int index = 0; index < action_1_3_Options.length; index++) (
                      Choice (
                        action_1_3_Options [index],
                        onPress: () => onPressChoice (action_1_3_SelectedOption, index),
                        isChosen: index == action_1_3_SelectedOption.value
                      )
                    )
                  ])
                )
              ),
              const SizedBox (
                height: 24
              ),
              const Separator (),
              const SizedBox (
                height: 24
              ),
              TextFieldComponent (context.texts.windowPublicationBodyTextFieldHint),
              const SizedBox (
                height: 24
              ),
              TitleComponent (context.texts.windowPublicationBodyTitle_2),
              const SizedBox (
                height: 24
              ),
              ActionComponent (
                context.texts.windowPublicationBodyAction_2_1,
                onPress: () => onPressAction (action_2_1_Key, action_2_1_Options, action_2_1_SelectedOption),
                activity: ChoiceActivity (
                  action_2_1_Options [action_2_1_SelectedOption.value],
                  key: action_2_1_Key,
                  menu: ChooseMenu ([
                    for (int index = 0; index < action_2_1_Options.length; index++) (
                      Choice (
                        action_2_1_Options [index],
                        onPress: () => onPressChoice (action_2_1_SelectedOption, index),
                        isChosen: index == action_2_1_SelectedOption.value
                      )
                    )
                  ])
                )
              ),
              const SizedBox (
                height: 8 * 2.75
              ),
              ActionComponent (
                context.texts.windowPublicationBodyAction_2_2,
                onPress: () => onPressAction (action_2_2_Key, action_2_2_Options, action_2_2_SelectedOption),
                activity: ChoiceActivity (
                  action_2_2_Options [action_2_2_SelectedOption.value],
                  key: action_2_2_Key,
                  menu: ChooseMenu ([
                    for (int index = 0; index < action_2_2_Options.length; index++) (
                      Choice (
                        action_2_2_Options [index],
                        onPress: () => onPressChoice (action_2_2_SelectedOption, index),
                        isChosen: index == action_2_2_SelectedOption.value
                      )
                    )
                  ])
                )
              )
            ]
          )
        ),
        actionLeft: ActionModel (
          context.texts.windowPublicationActionLeft,
          onPress: onPressWindowActionLeft,
          character: ActionCharacterModel.secondary
        ),
        actionRight: ActionModel (
          context.texts.windowPublicationActionRight,
          onPress: onPressWindowActionRight,
          isDisabled: !actionRightIsActive.value,
          character: colorWindowActionRight
        )
      )

    );

  }

}