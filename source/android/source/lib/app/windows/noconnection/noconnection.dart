// No connection window

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/window/window.dart';
import 'package:linette/app/widgets/window/widgets/bottom/models/action/action.dart';



class NoConnectionWindow extends ConsumerWidget {

  final bool isConnectionAutomatic;


  const NoConnectionWindow ({
    super.key,
    this.isConnectionAutomatic = false
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    void actionRightOnPress () {

      context.methods.freeze (ref);

      context.methods.navigateBack (context);

    }


    final String text = isConnectionAutomatic
      ? context.texts.windowNoConnectionBodyOnAutomaticConnection
      : context.texts.windowNoConnectionBody;


    return (

      Window (
        width: 340,
        title: context.texts.windowNoConnectionTitle,
        body: SingleChildScrollView (
          padding: const EdgeInsets.symmetric (
            horizontal: 20,
            vertical: 14
          ),
          child: Text (
            text,
            style: TextStyle (
              fontWeight: FontWeight.w400,
              fontSize: 16,
              color: context.colors.windowBodyText
            )
          )
        ),
        actionRight: ActionModel (
          context.texts.windowNoConnectionAction,
          type: ActionTypeModel.regular,
          onPress: actionRightOnPress
        )
      )

    );

  }

}