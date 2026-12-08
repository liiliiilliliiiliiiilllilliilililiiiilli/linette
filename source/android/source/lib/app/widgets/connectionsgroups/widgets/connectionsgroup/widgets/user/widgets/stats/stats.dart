// Connections groups global widget - Connections group - User - Stats

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/widgets/revealicon/revealicon.dart';



class Stats extends StatelessWidget {

  final String subscribers;
  final bool isChoosing;


  const Stats ({
    super.key,
    required this.subscribers,
    required this.isChoosing
  });


  @override Widget build (BuildContext context) {

    return (

      Row (
        children: [
          Text (
            subscribers,
            style: TextStyle (
              fontFamily: context.fonts.archivo,
              fontWeight: FontWeight.w600,
              fontSize: 15.5,
              color: context.colors.connectionUserStats
            )
          ),
          RevealIcon (
            isVisible: !isChoosing,
            child: Padding (
              padding: const EdgeInsets.only (
                left: 16
              ),
              child: SvgPicture.asset (
                context.icons.textFileldActionSearch,
                width: 14,
                height: 14,
                colorFilter: ColorFilter.mode (
                  context.colors.connectionUserIconRight,
                  BlendMode.srcIn
                )
              )
            )
          )
        ]
      )

    );

  }

}