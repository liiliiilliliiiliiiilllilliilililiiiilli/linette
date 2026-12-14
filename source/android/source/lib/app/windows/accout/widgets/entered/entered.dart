// Accout window - Entered

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/pages/published/published.dart';
import 'package:linette/app/pages/saved/saved.dart';
import 'package:linette/app/windows/confirmationaccountdeletion_1/confirmationaccountdeletion_1.dart';
import 'package:linette/app/windows/confirmationaccountexit/confirmationaccountexit.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/action.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/widgets/transitionactivity/transitionactivity.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/models/character/character.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/separator/separator.dart';
import 'widgets/user/user.dart';



class Entered extends ConsumerWidget {

  const Entered ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    void onPress_1 () async {

      final BuildContext contextRoot = Navigator.of(context, rootNavigator: true).context;


      context.methods.freeze (ref);

      context.methods.navigateBack (context);


      await Future.delayed (const Duration (milliseconds: 300));


      if (!contextRoot.mounted) {

        return;

      }


      contextRoot.methods.navigateTo (contextRoot, SavedPage.address);

    }


    void onPress_2 () async {

      final BuildContext contextRoot = Navigator.of(context, rootNavigator: true).context;


      context.methods.freeze (ref);

      context.methods.navigateBack (context);


      await Future.delayed (const Duration (milliseconds: 300));


      if (!contextRoot.mounted) {

        return;

      }


      contextRoot.methods.navigateTo (contextRoot, PublishedPage.address);

    }


    void onPress_3 () async {

      final BuildContext contextRoot = Navigator.of(context, rootNavigator: true).context;

      final ProviderContainer container = ProviderScope.containerOf (contextRoot);


      context.methods.navigateBack (context);


      await Future.delayed (const Duration (milliseconds: 150));


      if (!contextRoot.mounted) {

        return;

      }


      await contextRoot.methods.openWindow (
        contextRoot,
        container,
        window: const ConfirmationAccountExitWindow ()
      );

    }


    void onPress_4 () async {

      final BuildContext contextRoot = Navigator.of(context, rootNavigator: true).context;

      final ProviderContainer container = ProviderScope.containerOf (contextRoot);


      context.methods.navigateBack (context);


      await Future.delayed (const Duration (milliseconds: 150));


      if (!contextRoot.mounted) {

        return;

      }


      await contextRoot.methods.openWindow (
        contextRoot,
        container,
        window: const ConfirmationAccountDeletion_1_Window ()
      );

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