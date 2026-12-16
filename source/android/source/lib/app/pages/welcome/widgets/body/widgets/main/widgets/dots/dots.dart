// Welcome page - Body - Main - Dots

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';



class DotsComponent extends StatelessWidget {

  final int count;
  final int page;


  const DotsComponent ({
    super.key,
    required this.count,
    required this.page
  });


  @override Widget build (BuildContext context) {

    return (

      Row (
        key: ValueKey (context.colors),
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 8,
        children: [
          for (int i = 0; i < count; i++) (
            AnimatedContainer (
              duration: const Duration (
                milliseconds: 150
              ),
              curve: Curves.easeInOutCubic,
              width: 8,
              height: 8,
              decoration: BoxDecoration (
                shape: BoxShape.circle,
                color: i == page
                  ? context.colors.carouselDotChosen
                  : context.colors.carouselDotNotChosen
              )
            )
          )
        ]
      )

    );

  }

}