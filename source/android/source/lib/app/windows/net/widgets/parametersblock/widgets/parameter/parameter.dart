// Net window - Parameters block - Parameter

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';



class ParameterComponent extends StatelessWidget {

  final String stata;
  final String value;


  const ParameterComponent ({
    super.key,
    required this.stata,
    required this.value
  });


  @override Widget build (BuildContext context) {

    return (

      Row (
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 4,
        children: [
          Expanded (
            child: Text (
              stata,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle (
                fontWeight: FontWeight.w400,
                fontSize: 15.5,
                color: context.colors.windowBodyStataName
              )
            )
          ),
          AnimatedSwitcher (
            duration: const Duration (
              milliseconds: 300
            ),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            layoutBuilder: (Widget? currentChild, List <Widget> previousChildren) {
              return (
                Stack (
                  alignment: Alignment.centerRight,
                  children: [
                    ...previousChildren,
                    if (currentChild != null) (
                      currentChild
                    )
                  ]
                )
              );
            },
            child: Text (
              value,
              key: ValueKey (value),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.right,
              style: TextStyle (
                fontWeight: FontWeight.w500,
                fontSize: 15.5,
                color: context.colors.windowBodyStataValue
              )
            )
          )
        ]
      )

    );

  }

}