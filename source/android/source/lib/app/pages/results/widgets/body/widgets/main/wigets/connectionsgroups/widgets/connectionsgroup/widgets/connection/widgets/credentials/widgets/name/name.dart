// Results page - Body - Main - Connections groups - Connections group - Connection - Credentials - Name

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';



class Name extends StatelessWidget {

  final String name;


  const Name (
    this.name, {
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      Text (
        name,
        style: TextStyle (
          fontFamily: context.fonts.archivo,
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: context.colors.connectionCountryName
        )
      )

    );

  }

}