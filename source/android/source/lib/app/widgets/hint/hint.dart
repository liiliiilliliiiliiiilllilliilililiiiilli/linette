// Hint global widget

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/texts/texts.dart';



class Hint extends StatelessWidget {

  const Hint ({
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      Container (
        width: double.infinity,
        padding: const EdgeInsets.symmetric (
          horizontal: 20,
          vertical: 12
        ),
        decoration: BoxDecoration (
          border: Border.symmetric (
            horizontal: BorderSide (
              width: 2,
              color: context.colors.hintBorder
            )
          ),
          color: context.colors.hintBack
        ),
        child: Text (
          context.texts.pageSavedBodyHint,
          style: TextStyle (
            fontFamily: context.fonts.archivo,
            fontWeight: FontWeight.w500,
            fontSize: 15.5,
            color: context.colors.hintText
          )
        )
      )

    );

  }

}