// Home page - Body - Main - Status - Parameters - Ip address

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/texts/texts.dart';



class IpAddress extends StatelessWidget {

  final double scale;


  const IpAddress ({
    super.key,
    required this.scale
  });


  @override Widget build (BuildContext context) {

    return (

      Text (
        context.texts.pageHomeBodyTopParametersIpAddress,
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