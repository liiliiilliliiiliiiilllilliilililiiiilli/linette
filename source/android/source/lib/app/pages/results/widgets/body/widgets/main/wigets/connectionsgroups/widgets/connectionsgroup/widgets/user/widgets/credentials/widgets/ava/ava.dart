// Results page - Body - Main - Connections groups - Connections group - User - Credentials - Ava

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';



class Ava extends StatelessWidget {

  final String ava;


  const Ava (
    this.ava, {
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      Container (
        width: 42,
        height: 42,
        padding: const EdgeInsets.all (2.5),
        decoration: BoxDecoration (
          shape: BoxShape.circle,
          border: Border.all (
            width: 1.75,
            color: context.colors.circleBorder
          ),
          color: context.colors.circleBack
        ),
        clipBehavior: Clip.antiAlias,
        child: ClipOval (
          child: Image.asset (ava)
        )
      )

    );

  }

}