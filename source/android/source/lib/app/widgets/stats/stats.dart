// Stats global widget

import 'package:flutter/material.dart';
import 'package:linette/app/widgets/stats/widgets/stata/stata.dart';



class Stats extends StatelessWidget {

  final List <Stata> stats;


  const Stats (
    this.stats, {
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
          children: stats
        )
      )

    );

  }

}