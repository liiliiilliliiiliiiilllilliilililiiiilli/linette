// Account window - Not entered

import 'package:flutter/material.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/widgets/textfield/textfield.dart';
import 'package:linette/app/widgets/window/widgets/body/widgets/title/title.dart';
import 'widgets/hint/hint.dart';



class NotEntered extends StatelessWidget {

  const NotEntered ({
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      Column (
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          TitleComponent (context.texts.windowAccountNotEnteredBodyTitle),
          Column (
            spacing: 16 / 1.5,
            children: [
              TextFieldComponent (context.texts.windowAccountNotEnteredBodyTextFieldHintLogin),
              TextFieldComponent (context.texts.windowAccountNotEnteredBodyTextFieldHintPassword)
            ]
          ),
          const Hint ()
        ]
      )

    );

  }

}