// Connections graph block global widget

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/widgets/graph/graph.dart';



class ConnectionsGraphBlock extends StatelessWidget {

  final String title;
  final List <double>? graph;


  const ConnectionsGraphBlock ({
    super.key,
    required this.title,
    required this.graph
  });


  @override Widget build (BuildContext context) {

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
              color: context.colors.connectionsGraphBlockBorder
            ),
            borderRadius: BorderRadius.circular (16),
            color: context.colors.connectionsGraphBlockBack
          ),
          child: Column (
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Text (
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle (
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  height: 1,
                  color: context.colors.connectionsGraphBlockTitle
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
                          colorLine: context.colors.connectionsGraphBlockGraphLine,
                          colorLineDrop: context.colors.connectionsGraphBlockGraphLineDrop,
                          colorDotBack: context.colors.connectionsGraphBlockGraphDotBack,
                          colorDotBorderInside: context.colors.connectionsGraphBlockGraphDotBorderInside,
                          colorDotBorderOutside: context.colors.connectionsGraphBlockGraphDotBorderOutside,
                          strokeWidth: 2.5,
                          dotRadius: 3.5,
                          pointSpacing: 24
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