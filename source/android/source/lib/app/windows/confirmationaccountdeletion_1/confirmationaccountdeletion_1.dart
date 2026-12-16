// Confirmation account deletion 1 window

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/windows/accout/accout.dart';
import 'package:linette/app/windows/confirmationaccountdeletion_2/confirmationaccountdeletion_2.dart';
import 'package:linette/app/widgets/window/window.dart';
import 'package:linette/app/widgets/window/widgets/bottom/models/action/action.dart';



class ConfirmationAccountDeletion_1_Window extends ConsumerWidget {

  const ConfirmationAccountDeletion_1_Window ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    void actionLeftOnPress () async {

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
        window: const AccoutWindow ()
      );

    }


    void actionRightOnPress () async {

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
        window: const ConfirmationAccountDeletion_2_Window ()
      );

    }


    return (

      PopScope (
        canPop: false,
        onPopInvokedWithResult: (bool didPop, Object? result) {
          if (didPop) {
            return;
          }
          actionLeftOnPress ();
        },
        child: Window (
          width: 340,
          title: context.texts.windowConfirmationAccountDeletion_1_Title,
          body: SingleChildScrollView (
            padding: const EdgeInsets.symmetric (
              horizontal: 20,
              vertical: 14
            ),
            child: Text (
              context.texts.windowConfirmationAccountDeletion_1_Body,
              style: TextStyle (
                fontWeight: FontWeight.w400,
                fontSize: 16,
                color: context.colors.windowBodyText
              )
            )
          ),
          actionLeft: ActionModel (
            context.texts.windowConfirmationAccountDeletion_1_ActionLeft,
            character: ActionCharacterModel.secondary,
            onPress: actionLeftOnPress
          ),
          actionRight: ActionModel (
            context.texts.windowConfirmationAccountDeletion_1_ActionRight,
            character: ActionCharacterModel.important,
            onPress: actionRightOnPress
          )
        )
      )

    );

  }

}