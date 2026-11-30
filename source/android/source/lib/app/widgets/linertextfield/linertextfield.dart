// Liner text field global widget

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/widgets/textfield/textfield.dart';
import 'package:linette/app/widgets/textfield/models/icon/icon.dart';



class LinerTextField extends StatelessWidget {

  final String hint;


  const LinerTextField (
    this.hint, {
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      Stack (
        alignment: Alignment.centerLeft,
        children: [
          Container (
            width: double.infinity,
            height: 2,
            color: context.colors.line
          ),
          Padding (
            padding: const EdgeInsets.symmetric (
              horizontal: 8 * 4
            ),
            child: Container (
              padding: const EdgeInsets.symmetric (
                horizontal: 6
              ),
              color: context.colors.bodyBack,
              child: TextFieldComponent (
                hint,
                iconFirst: TextFieldIcon (
                  context.icons.textFileldActionFilter,
                  onPress: () {}
                ),
                iconSecond: TextFieldIcon (
                  context.icons.textFileldActionSearch,
				          size: 15,
                  onPress: () {}
                ),
                paddingHorizontal: 13.25,
                paddingVertical: 13.25
              )
            )
          )
        ]
      )

    );

  }

}