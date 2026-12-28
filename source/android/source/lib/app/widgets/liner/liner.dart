// Liner global widget

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';



class Liner extends StatelessWidget {

  final String text;
  final Color colorBack;
  final double? maxWidth;


  const Liner (
    this.text, {
    super.key,
    required this.colorBack,
    this.maxWidth
  });


  @override Widget build (BuildContext context) {

    return (

      LayoutBuilder (
        builder: (BuildContext context, BoxConstraints constraints) {
          double offsetLeft = 38;
          if ((maxWidth != null) && (constraints.maxWidth > maxWidth!)) {
            offsetLeft += ((constraints.maxWidth - maxWidth!) / 2);
          }
          return (
            Stack (
              alignment: Alignment.centerLeft,
              children: [
                Container (
                  width: double.infinity,
                  height: 2,
                  color: context.colors.line
                ),
                Transform.translate (
                  offset: Offset (offsetLeft, -2),
                  child: Container (
                    height: 38,
                    padding: const EdgeInsets.symmetric (
                      horizontal: 8
                    ),
                    color: colorBack,
                    child: Center (
                      widthFactor: 1,
                      child: Text (
                        text,
                        style: TextStyle (
                          fontFamily: context.fonts.archivo,
                          fontWeight: FontWeight.w700,
                          fontSize: 25,
                          color: context.colors.lineText
                        )
                      )
                    )
                  )
                )
              ]
            )
          );
        }
      )

    );

  }

}