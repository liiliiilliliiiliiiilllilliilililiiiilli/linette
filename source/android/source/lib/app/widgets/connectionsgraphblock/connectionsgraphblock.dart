// Connections graph block global widget

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';



class ConnectionsGraphBlock extends StatelessWidget {

  final String title;
  final String graph;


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
            spacing: 8,
            children: [
              Text (
                title,
                style: TextStyle (
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  height: 1,
                  color: context.colors.connectionsGraphBlockTitle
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
                        color: context.colors.connectionsGraphBlockGraph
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