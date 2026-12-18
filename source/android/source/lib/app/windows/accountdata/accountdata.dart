// Account data window

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/windows/account/account.dart';
import 'package:linette/app/windows/ensureaccountdelete/ensureaccountdelete.dart';
import 'package:linette/app/widgets/avachanger/avachanger.dart';
import 'package:linette/app/widgets/textfield/textfield.dart';
import 'package:linette/app/widgets/window/window.dart';
import 'package:linette/app/widgets/window/widgets/bottom/models/action/action.dart';



class AccountDataWindow extends ConsumerWidget {

  const AccountDataWindow ({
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
          title: context.texts.windowAccountDataTitle,
          body: SingleChildScrollView (
            padding: const EdgeInsets.symmetric (
              horizontal: 20,
              vertical: 14
            ),
            child: Column (
              spacing: 16,
              children: [
                AvaChanger (
                  context.icons.ava_1,
                  text: context.texts.windowAccountDataBodyAvaChangerHint
                ),
                TextFieldComponent (
                  context.texts.windowAccountDataBodyTextFieldHint,
                  text: context.texts.windowAccountDataBodyTextFieldText,
                )
              ]
            )
          ),
          actionLeft: ActionModel (
            context.texts.windowAccountDataActionLeft,
            type: ActionTypeModel.secondary,
            onPress: actionLeftOnPress
          ),
          actionRight: ActionModel (
            context.texts.windowAccountDataActionRight,
            type: ActionTypeModel.regular,
            onPress: actionRightOnPress
          )
        )
      )

    );

  }

}