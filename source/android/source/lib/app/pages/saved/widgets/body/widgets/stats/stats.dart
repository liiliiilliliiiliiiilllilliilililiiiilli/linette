// Saved page - Body - Stats

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/texts/texts.dart';



class Stats extends StatelessWidget {

  const Stats ({
    super.key
  });


  @override Widget build (BuildContext context) {


    return (

      Text (
        context.texts.pageSavedBodyStats,
        style: TextStyle (
          fontWeight: FontWeight.w500,
          fontSize: 12.5,
          color: context.colors.stats
        )
      )

    );

  }

}