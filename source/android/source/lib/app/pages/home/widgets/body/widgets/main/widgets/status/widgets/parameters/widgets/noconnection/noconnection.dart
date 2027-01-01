// Home page - Body - Main - Status - Parameters - No connection

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/texts/texts.dart';



class NoConnection extends StatelessWidget {

  final double scale;


  const NoConnection ({
    super.key,
    required this.scale
  });


  @override Widget build (BuildContext context) {

    return (

      Text (
        context.texts.pageHomeBodyTopParametersNoConnection,
        strutStyle: StrutStyle (
          fontFamily: context.fonts.archivo,
          fontWeight: FontWeight.w600,
          fontSize: 18.5 * scale,
          height: 1,
          forceStrutHeight: true
        ),
        style: TextStyle (
          fontFamily: context.fonts.archivo,
          fontWeight: FontWeight.w600,
          fontSize: 18.5 * scale,
          height: 1,
          color: context.colors.statusParameters
        )
      )

    );

  }

}