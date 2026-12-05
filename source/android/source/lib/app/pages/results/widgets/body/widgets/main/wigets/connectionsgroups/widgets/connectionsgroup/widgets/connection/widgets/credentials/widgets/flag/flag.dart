// Results page - Body - Main - Connections groups - Connections group - Connection - Credentials - Flag

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:linette/app/modules/colors/colors.dart';



class Flag extends StatelessWidget {

  final String flag;


  const Flag (
    this.flag, {
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      Container (
        width: 42 - 8,
        height: 42 - 8,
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
          child: SvgPicture.asset (flag)
        )
      )

    );

  }

}