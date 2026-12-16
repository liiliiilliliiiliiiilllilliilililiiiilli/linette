// Account window

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/window/window.dart';
import 'package:linette/app/widgets/window/widgets/bottom/models/action/action.dart';
import 'widgets/entered/entered.dart';
import 'widgets/notentered/notentered.dart';



class AccountWindow extends HookConsumerWidget {

  const AccountWindow ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ValueNotifier <bool> didEnter = useState (true);

    final ValueNotifier <bool> actionIsActive = useState (true);


    void actionRightOnPress () {

      context.methods.freeze (ref);

      context.methods.navigateBack (context);

    }


    final ActionTypeModel color = !actionIsActive.value
      ? ActionTypeModel.disabled
      : ActionTypeModel.regular;


    return (

      Window (
        width: 340,
        title: context.texts.windowAccountNotEnteredTitle,
        body: SingleChildScrollView (
          padding: const EdgeInsets.symmetric (
            horizontal: 20,
            vertical: 14
          ),
          child: (!didEnter.value) ? (
            const NotEntered ()
          ) : (
            const Entered ()
          )
        ),
        actionRight: ActionModel (
          context.texts.windowAccountEnteredAction,
          type: color,
          isDisabled: !actionIsActive.value,
          onPress: actionRightOnPress
        )
      )

    );

  }

}