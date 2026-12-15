// Wallet window - Table - Graph

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/widgets/graph/graph.dart';



class GraphComponent extends StatelessWidget {

  final List <double> values;
  final double height;


  const GraphComponent ({
    super.key,
    required this.values,
    this.height = 60
  });


  @override Widget build (BuildContext context) {

    return (

      SizedBox (
        width: double.infinity,
        height: height,
        child: LayoutBuilder (
          builder: (BuildContext context, BoxConstraints constraints) {
            return (
              Graph (
                values,
                width: constraints.maxWidth,
                height: constraints.maxHeight,
                colorLine: context.colors.windowBodyTableGraphLine,
                colorDotBack: context.colors.windowBodyTableGraphDotBack,
                colorDotBorderInside: context.colors.windowBodyTableGraphDotBorderInside,
                colorDotBorderOutside: context.colors.windowBodyTableGraphDotBorderOutside,
                colorLineDrop: context.colors.windowBodyTableGraphLineDrop
              )
            );
          }
        )
      )

    );

  }

}