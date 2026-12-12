// Accout window - Entered

import 'package:flutter/material.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/action.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/widgets/transitionactivity/transitionactivity.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/models/character/character.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/separator/separator.dart';
import 'widgets/user/user.dart';



class Entered extends StatelessWidget {

  const Entered ({
    super.key
  });


  @override Widget build (BuildContext context) {

    void onPress_1 () {

      return;

    }


    void onPress_2 () {

      return;

    }


    void onPress_3 () {

      return;

    }


    void onPress_4 () {

      return;

    }


    return (

      Column (
        spacing: 8 * 3,
        children: [
          const User (),
          ActionComponent (
            context.texts.windowAccountEnteredBodyActionsSavedConnections,
            onPress: onPress_1,
            character: ActionCharacter.regular,
            activity: const TransitionActivity ()
          ),
          ActionComponent (
            context.texts.windowAccountEnteredBodyActionsPublishedConnections,
            onPress: onPress_2,
            character: ActionCharacter.regular,
            activity: const TransitionActivity ()
          ),
          const Separator (),
          ActionComponent (
            context.texts.windowAccountEnteredBodyActionsExit,
            onPress: onPress_3,
            character: ActionCharacter.critical,
            activity: const TransitionActivity (
              character: ActionCharacter.critical
            )
          ),
          ActionComponent (
            context.texts.windowAccountEnteredBodyActionsDeleteAccount,
            onPress: onPress_4,
            character: ActionCharacter.critical,
            activity: const TransitionActivity (
              character: ActionCharacter.critical
            )
          )
        ]
      )

    );

  }

}