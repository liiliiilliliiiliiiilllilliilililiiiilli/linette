// Stats global widget

import 'package:flutter/material.dart';
import 'widgets/stata/stata.dart';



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
          horizontal: 20,
          vertical: 16
        ),
        child: Column (
          spacing: 8,
          children: stats
        )
      )

    );

  }

}