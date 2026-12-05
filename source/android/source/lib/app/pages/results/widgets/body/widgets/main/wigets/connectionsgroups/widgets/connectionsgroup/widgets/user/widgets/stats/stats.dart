// Results page - Body - Main - Connections groups - Connections group - User - Stats

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';



class Stats extends StatelessWidget {

  final String subscribers;


  const Stats ({
    super.key,
    required this.subscribers
  });


  @override Widget build (BuildContext context) {

    return (

      Text (
        subscribers,
        style: TextStyle (
          fontFamily: context.fonts.archivo,
          fontWeight: FontWeight.w600,
          fontSize: 15.5,
          color: context.colors.connectionUserStats
        )
      )

    );

  }

}