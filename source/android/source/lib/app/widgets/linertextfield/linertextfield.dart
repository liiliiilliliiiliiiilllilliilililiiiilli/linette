// Liner text field global widget

import 'package:flutter/material.dart';
import 'package:linette/app/widgets/textfield/textfield.dart';



class LinerTextField extends StatelessWidget {

  final String hint;


  const LinerTextField (
    this.hint, {
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      Padding (
        padding: const EdgeInsets.symmetric (
          horizontal: 32
        ),
        child: TextFieldComponent (
          hint,
          // iconsRight: [
          //   SvgPicture.asset (
          //     context.icons.windowBodyActionTransition,
          //     width: 14.25,
          //     height: 14.25,
          //     colorFilter: ColorFilter.mode (
          //       context.colors.blockBack,
          //       BlendMode.srcIn
          //     )
          //   ),
          //   SvgPicture.asset (
          //     context.icons.windowBodyActionTransition,
          //     width: 14.25,
          //     height: 14.25,
          //     colorFilter: ColorFilter.mode (
          //       context.colors.blockBack,
          //       BlendMode.srcIn
          //     )
          //   )
          // ]
        )
      )

    );

  }

}