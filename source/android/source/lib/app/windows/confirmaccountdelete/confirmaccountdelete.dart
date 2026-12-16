// Confirm account delete window

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/windows/account/account.dart';
import 'package:linette/app/windows/ensureaccountdelete/ensureaccountdelete.dart';
import 'package:linette/app/widgets/window/window.dart';
import 'package:linette/app/widgets/window/widgets/bottom/models/action/action.dart';



class ConfirmAccountDeleteWindow extends ConsumerWidget {

  const ConfirmAccountDeleteWindow ({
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
        window: const AccountWindow ()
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
        window: const EnsureAccountDeleteWindow ()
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
          title: context.texts.windowConfirmAccountDeleteTitle,
          body: SingleChildScrollView (
            padding: const EdgeInsets.symmetric (
              horizontal: 20,
              vertical: 14
            ),
            child: Text (
              context.texts.windowConfirmAccountDeleteBody,
              style: TextStyle (
                fontWeight: FontWeight.w400,
                fontSize: 16,
                color: context.colors.windowBodyText
              )
            )
          ),
          actionLeft: ActionModel (
            context.texts.windowConfirmAccountDeleteActionLeft,
            type: ActionTypeModel.secondary,
            onPress: actionLeftOnPress
          ),
          actionRight: ActionModel (
            context.texts.windowConfirmAccountDeleteActionRight,
            type: ActionTypeModel.important,
            onPress: actionRightOnPress
          )
        )
      )

    );

  }

}