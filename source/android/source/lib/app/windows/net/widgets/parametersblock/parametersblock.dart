// Net window - Parameters block

import 'package:flutter/material.dart';
import 'widgets/parameter/parameter.dart';
import 'widgets/title/title.dart';



class ParametersBlock extends StatelessWidget {

  final bool darkened;
  final TitleComponent title;
  final List <ParameterComponent> parameters;


  const ParametersBlock ({
    super.key,
    this.darkened = false,
    required this.title,
    required this.parameters
  });


  @override Widget build (BuildContext context) {

    final double opacity = darkened
      ? 0.25
      : 1;


    return (

      AnimatedOpacity (
        duration: const Duration (
          milliseconds: 300
        ),
        curve: Curves.easeInOut,
        opacity: opacity,
        child: Column (
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8 * 2,
          children: [
            title,
            Column (
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8 * 1,
              children: parameters
            )
          ]
        )
      )

    );

  }

}