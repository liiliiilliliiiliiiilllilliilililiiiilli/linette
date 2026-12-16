// Confirmation connections delition window

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/window/window.dart';
import 'package:linette/app/widgets/window/widgets/bottom/models/action/action.dart';



class ConfirmationConnectionsDelitionWindow extends StatelessWidget {

  final int chooseCount;
  final void Function ()? onConfirm;


  const ConfirmationConnectionsDelitionWindow ({
    super.key,
    required this.chooseCount,
    required this.onConfirm
  });


  @override Widget build (BuildContext context) {

    void actionLeftOnPress () {

      context.methods.navigateBack (context);

    }


    void actionRightOnPress () {

      onConfirm?.call ();

      context.methods.navigateBack (context);

    }


    return (

      Window (
        width: 340,
        title: context.texts.windowConfirmationConnectionsDelitionTitle,
        body: SingleChildScrollView (
          padding: const EdgeInsets.symmetric (
            horizontal: 20,
            vertical: 14
          ),
          child: Text (
            context.texts.windowConfirmationConnectionsDelitionBody (chooseCount),
            style: TextStyle (
              fontWeight: FontWeight.w400,
              fontSize: 16,
              color: context.colors.windowBodyText
            )
          )
        ),
        actionLeft: ActionModel (
          context.texts.windowConfirmationConnectionsDelitionActionLeft,
          character: ActionCharacterModel.secondary,
          onPress: actionLeftOnPress
        ),
        actionRight: ActionModel (
          context.texts.windowConfirmationConnectionsDelitionActionRight,
          character: ActionCharacterModel.important,
          onPress: actionRightOnPress
        )
      )

    );

  }

}