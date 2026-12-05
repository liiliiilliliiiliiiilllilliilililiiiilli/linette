// Results page - Body - Main - Connections groups - Connections group - Action

import 'package:flutter/material.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/widgets/textbutton/models/icons/icons.dart';
import 'package:linette/app/widgets/textbutton/textbutton.dart';



class ActionComponent extends StatelessWidget {

  final String text;
  final void Function ()? onPress;


  const ActionComponent (
    this.text, {
    super.key,
    this.onPress
  });


  @override Widget build (BuildContext context) {

    return (

      TextButtonComponent (
        text,
        onPress: onPress,
        icons: TextButtonIcons (
          right: TextButtonIcon (
            context.icons.buttonAppBarBack,
            size: 12.5,
            angle: 90
          )
        )
      )

    );

  }

}