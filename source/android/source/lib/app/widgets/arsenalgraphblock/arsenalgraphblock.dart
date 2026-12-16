// Arsenal graph block global widget

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/widgets/graph/graph.dart';
import 'models/accent/accent.dart';



class ArsenalGraphBlock extends StatelessWidget {

  final String title;
  final List <double>? graph;
  final ArsenalGraphBlockAccent accent;


  const ArsenalGraphBlock ({
    super.key,
    required this.accent,
    required this.title,
    required this.graph
  });


  @override Widget build (BuildContext context) {

    final Color colorBack;
    final Color colorBorder;
    final Color colorTitle;
    final Color colorGraphLine;
    final Color colorGraphLineDrop;
    final Color colorGraphDotBack;
    final Color colorGraphDotBorderInside;
    final Color colorGraphDotBorderOutside;


    switch (accent) {

      case ArsenalGraphBlockAccent.exchange:

        colorBack = context.colors.arsenalGraphBlockExchangeBack;
        colorBorder = context.colors.arsenalGraphBlockExchangeBorder;
        colorTitle = context.colors.arsenalGraphBlockExchangeTitle;
        colorGraphLine = context.colors.arsenalGraphBlockExchangeGraphLine;
        colorGraphLineDrop = context.colors.arsenalGraphBlockExchangeGraphLineDrop;
        colorGraphDotBack = context.colors.arsenalGraphBlockExchangeGraphDotBack;
        colorGraphDotBorderInside = context.colors.arsenalGraphBlockExchangeGraphDotBorderInside;
        colorGraphDotBorderOutside = context.colors.arsenalGraphBlockExchangeGraphDotBorderOutside;

        break;

      case ArsenalGraphBlockAccent.decentralization:

        colorBack = context.colors.arsenalGraphBlockDecentralizationBack;
        colorBorder = context.colors.arsenalGraphBlockDecentralizationBorder;
        colorTitle = context.colors.arsenalGraphBlockDecentralizationTitle;
        colorGraphLine = context.colors.arsenalGraphBlockDecentralizationGraphLine;
        colorGraphLineDrop = context.colors.arsenalGraphBlockDecentralizationGraphLineDrop;
        colorGraphDotBack = context.colors.arsenalGraphBlockDecentralizationGraphDotBack;
        colorGraphDotBorderInside = context.colors.arsenalGraphBlockDecentralizationGraphDotBorderInside;
        colorGraphDotBorderOutside = context.colors.arsenalGraphBlockDecentralizationGraphDotBorderOutside;

        break;

      case ArsenalGraphBlockAccent.spam:

        colorBack = context.colors.arsenalGraphBlockSpamBack;
        colorBorder = context.colors.arsenalGraphBlockSpamBorder;
        colorTitle = context.colors.arsenalGraphBlockSpamTitle;
        colorGraphLine = context.colors.arsenalGraphBlockSpamGraphLine;
        colorGraphLineDrop = context.colors.arsenalGraphBlockSpamGraphLineDrop;
        colorGraphDotBack = context.colors.arsenalGraphBlockSpamGraphDotBack;
        colorGraphDotBorderInside = context.colors.arsenalGraphBlockSpamGraphDotBorderInside;
        colorGraphDotBorderOutside = context.colors.arsenalGraphBlockSpamGraphDotBorderOutside;

        break;

    }


    return (

      Padding (
        padding: const EdgeInsets.symmetric (
          horizontal: 20
        ),
        child: Container (
          height: 137,
          padding: const EdgeInsets.only (
            top: 12,
            left: 16,
            right: 16,
            bottom: 12
          ),
          decoration: BoxDecoration (
            border: Border.all (
              width: 2,
              color: colorBorder
            ),
            borderRadius: BorderRadius.circular (16),
            color: colorBack
          ),
          child: Column (
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Text (
                title,
                style: TextStyle (
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  height: 1,
                  color: colorTitle
                )
              ),
              Expanded (
                child: (graph != null) ? (
                  LayoutBuilder (
                    builder: (BuildContext context, BoxConstraints constraints) {
                      return (
                        Graph (
                          graph!,
                          width: constraints.maxWidth,
                          height: constraints.maxHeight,
                          colorLine: colorGraphLine,
                          colorLineDrop: colorGraphLineDrop,
                          colorDotBack: colorGraphDotBack,
                          colorDotBorderInside: colorGraphDotBorderInside,
                          colorDotBorderOutside: colorGraphDotBorderOutside,
                          strokeWidth: 2.5,
                          dotRadius: 3.5
                        )
                      );
                    }
                  )
                ) : (
                  const SizedBox ()
                )
              )
            ]
          )
        )
      )

    );

  }

}