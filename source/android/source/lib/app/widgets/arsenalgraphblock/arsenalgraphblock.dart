// Arsenal graph block global widget

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'models/accent/accent.dart';



class ArsenalGraphBlock extends StatelessWidget {

  final String title;
  final String graph;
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
    final Color colorGraph;


    switch (accent) {

      case ArsenalGraphBlockAccent.exchange:

        colorBack = context.colors.arsenalGraphBlockExchangeBack;
        colorBorder = context.colors.arsenalGraphBlockExchangeBorder;
        colorTitle = context.colors.arsenalGraphBlockExchangeTitle;
        colorGraph = context.colors.arsenalGraphBlockExchangeGraph;

        break;

      case ArsenalGraphBlockAccent.decentralization:

        colorBack = context.colors.arsenalGraphBlockDecentralizationBack;
        colorBorder = context.colors.arsenalGraphBlockDecentralizationBorder;
        colorTitle = context.colors.arsenalGraphBlockDecentralizationTitle;
        colorGraph = context.colors.arsenalGraphBlockDecentralizationGraph;

        break;

      case ArsenalGraphBlockAccent.spam:

        colorBack = context.colors.arsenalGraphBlockSpamBack;
        colorBorder = context.colors.arsenalGraphBlockSpamBorder;
        colorTitle = context.colors.arsenalGraphBlockSpamTitle;
        colorGraph = context.colors.arsenalGraphBlockSpamGraph;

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
            spacing: 8,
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
                child: SizedBox (
                  width: double.infinity,
                  child: Center (
                    child: Text (
                      graph,
                      style: TextStyle (
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        height: 1,
                        color: colorGraph
                      )
                    )
                  )
                )
              )
            ]
          )
        )
      )

    );

  }

}