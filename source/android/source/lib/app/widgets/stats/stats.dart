// Stats global widget

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/texts/texts.dart';



class Stats extends StatelessWidget {

  const Stats ({
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      Container (
        width: double.infinity,
        padding: const EdgeInsets.symmetric (
          vertical: 16,
          horizontal: 20
        ),
        child: Column (
          spacing: 8,
          children: [
            Row (
              children: [
                Text (
                  context.texts.pageSavedBodyStats_1_Name,
                  style: TextStyle (
                    fontFamily: context.fonts.archivo,
                    fontWeight: FontWeight.w500,
                    fontSize: 15.5,
                    color: context.colors.stataName
                  )
                ),
                Text (
                  context.texts.pageSavedBodyStats_1_Value,
                  style: TextStyle (
                    fontFamily: context.fonts.archivo,
                    fontWeight: FontWeight.w600,
                    fontSize: 15.5,
                    color: context.colors.statsValueGood
                  )
                )
              ]
            ),
            Row (
              children: [
                Text (
                  context.texts.pageSavedBodyStats_2_Name,
                  style: TextStyle (
                    fontFamily: context.fonts.archivo,
                    fontWeight: FontWeight.w500,
                    fontSize: 15.5,
                    color: context.colors.stataName
                  )
                ),
                Text (
                  context.texts.pageSavedBodyStats_2_Value,
                  style: TextStyle (
                    fontFamily: context.fonts.archivo,
                    fontWeight: FontWeight.w600,
                    fontSize: 15.5,
                    color: context.colors.statsValueGood
                  )
                )
              ]
            ),
            Row (
              children: [
                Text (
                  context.texts.pageSavedBodyStats_3_Name,
                  style: TextStyle (
                    fontFamily: context.fonts.archivo,
                    fontWeight: FontWeight.w500,
                    fontSize: 15.5,
                    color: context.colors.stataName
                  )
                ),
                Text (
                  context.texts.pageSavedBodyStats_3_Value,
                  style: TextStyle (
                    fontFamily: context.fonts.archivo,
                    fontWeight: FontWeight.w600,
                    fontSize: 15.5,
                    color: context.colors.statsValueMedium
                  )
                )
              ]
            )
          ]
        )
      )

    );

  }

}