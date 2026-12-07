// Saved page - Body - Hint

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/texts/texts.dart';



class Hint extends StatelessWidget {

  const Hint ({
    super.key
  });


  @override Widget build (BuildContext context) {


    return (

      Container (
        padding: const EdgeInsets.symmetric (
          vertical: 8,
          horizontal: 16
        ),
        color: context.colors.hintBack,
        child: Text (
          context.texts.pageSavedBodyHint,
          style: TextStyle (
            fontWeight: FontWeight.w500,
            fontSize: 12.5,
            color: context.colors.hintText
          )
        )
      )

    );

  }

}