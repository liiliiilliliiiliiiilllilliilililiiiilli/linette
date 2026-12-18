// Account window - Entered

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/pages/published/published.dart';
import 'package:linette/app/pages/saved/saved.dart';
import 'package:linette/app/windows/accountdata/accountdata.dart';
import 'package:linette/app/windows/confirmaccountdelete/confirmaccountdelete.dart';
import 'package:linette/app/windows/confirmaccountlogout/confirmaccountlogout.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/action.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/widgets/transitionactivity/transitionactivity.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/action/models/type/type.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/separator/separator.dart';
import 'widgets/user/user.dart';



class Entered extends ConsumerWidget {

  const Entered ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    void onPressUser () async {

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
        window: const AccountDataWindow ()
      );

    }


    void onPressAction_1 () async {

      final BuildContext contextRoot = Navigator.of(context, rootNavigator: true).context;


      context.methods.freeze (ref);

      context.methods.navigateBack (context);


      await Future.delayed (const Duration (milliseconds: 300));


      if (!contextRoot.mounted) {

        return;

      }


      contextRoot.methods.navigateTo (contextRoot, SavedPage.address);

    }


    void onPressAction_2 () async {

      final BuildContext contextRoot = Navigator.of(context, rootNavigator: true).context;


      context.methods.freeze (ref);

      context.methods.navigateBack (context);


      await Future.delayed (const Duration (milliseconds: 300));


      if (!contextRoot.mounted) {

        return;

      }


      contextRoot.methods.navigateTo (contextRoot, PublishedPage.address);

    }


    void onPressAction_3 () async {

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
        window: const ConfirmAccountLogOutWindow ()
      );

    }


    void onPressAction_4 () async {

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
        window: const ConfirmAccountDeleteWindow ()
      );

    }


    return (

      Column (
        spacing: 8 * 3,
        children: [
          User (
            onPress: onPressUser
          ),
          ActionComponent (
            context.texts.windowAccountEnteredBodyActionsSavedConnections,
            type: ActionType.regular,
            onPress: onPressAction_1,
            activity: const TransitionActivity ()
          ),
          ActionComponent (
            context.texts.windowAccountEnteredBodyActionsPublishedConnections,
            type: ActionType.regular,
            onPress: onPressAction_2,
            activity: const TransitionActivity ()
          ),
          const Separator (),
          ActionComponent (
            context.texts.windowAccountEnteredBodyActionsLogOut,
            type: ActionType.critical,
            onPress: onPressAction_3,
            activity: const TransitionActivity (
              type: ActionType.critical
            )
          ),
          ActionComponent (
            context.texts.windowAccountEnteredBodyActionsDeleteAccount,
            type: ActionType.critical,
            onPress: onPressAction_4,
            activity: const TransitionActivity (
              type: ActionType.critical
            )
          )
        ]
      )

    );

  }

}