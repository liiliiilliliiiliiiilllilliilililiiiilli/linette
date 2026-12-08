// Choose box global widget

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';



class ChooseBox extends StatelessWidget {

  final bool isVisible;
  final bool isSelected;


  const ChooseBox ({
    super.key,
    required this.isVisible,
    required this.isSelected
  });


  @override Widget build (BuildContext context) {

    final double opacity = isVisible
      ? 1
      : 0;


    final Color colorInsides;
    final Color colorOutsides;


    switch (isSelected) {

      case true:

        colorInsides = context.colors.radioButtonInsidesChosen;
        colorOutsides = context.colors.radioButtonOutsidesChosen;

        break;

      case false:

        colorInsides = context.colors.radioButtonInsidesNotChosen;
        colorOutsides = context.colors.radioButtonOutsidesNotChosen;

        break;

    }


    return (

      AnimatedOpacity (
        opacity: opacity,
        duration: const Duration (
          milliseconds: 128
        ),
        child: AnimatedSize (
          duration: const Duration (
            milliseconds: 150
          ),
          curve: Curves.easeOut,
          alignment: Alignment.centerLeft,
          child: isVisible ? (
            Padding (
              padding: const EdgeInsets.only (
                right: 8
              ),
              child: Container (
                decoration: BoxDecoration (
                  border: Border.all (
                    width: 1.5,
                    color: colorOutsides
                  ),
                  borderRadius: BorderRadius.circular (6),
                  color: context.colors.radioButtonBack
                ),
                child: Padding (
                  padding: const EdgeInsets.all (2.5),
                  child: Container (
                    width: 11,
                    height: 11,
                    decoration: BoxDecoration (
                      borderRadius: BorderRadius.circular (2.5),
                      color: colorInsides
                    )
                  )
                )
              )
            )
          ) : (
            const SizedBox.shrink ()
          )
        )
      )

    );

  }

}