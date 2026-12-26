// Window global widget

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/widgets/windowwrapper/windowwrapper.dart';
import 'widgets/body/body.dart';
import 'widgets/bottom/bottom.dart';
import 'widgets/bottom/models/action/action.dart';
import 'widgets/top/top.dart';



class Window extends StatelessWidget {

  final double width;
  final bool isExpanded;
  final String title;
  final Widget body;
  final ActionModel? actionLeft;
  final ActionModel actionRight;
  final ValueNotifier <bool>? actionIsActive;


  const Window ({
    super.key,
    required this.width,
    this.isExpanded = false,
    required this.title,
    required this.body,
    this.actionLeft,
    required this.actionRight,
    this.actionIsActive
  });


  @override Widget build (BuildContext context) {

    final Size screen = MediaQuery.sizeOf (context);


    const double screenEdgesPadding = 12;


    final double effectiveWidth = math.min (
      width,
      math.max (0, screen.width - screenEdgesPadding * 2)
    );

    final double effectiveMaxHeight = math.min (
      500,
      math.max (0, screen.height - screenEdgesPadding * 2)
    );


    return (

      WindowWrapper (
        child: Material (
          type: MaterialType.transparency,
          child: Stack (
            fit: StackFit.expand,
            children: [
              GestureDetector (
                behavior: HitTestBehavior.opaque,
                onTap: () => context.methods.closeWindows (context)
              ),
              Center (
                child: Container (
                  decoration: BoxDecoration (
                    boxShadow: [
                      BoxShadow (
                        blurRadius: 12,
                        spreadRadius: 5,
                        offset: const Offset (0, 10),
                        color: context.colors.windowShadow
                      )
                    ]
                  ),
                  child: ClipRRect (
                    borderRadius: BorderRadius.circular (8),
                    child: ConstrainedBox (
                      constraints: BoxConstraints (
                        maxHeight: effectiveMaxHeight
                      ),
                      child: Container (
                        width: effectiveWidth,
                        color: context.colors.windowBodyBack,
                        child: Column (
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TopComponent (title),
                            BodyComponent (
                              isExpanded: isExpanded,
                              child: body
                            ),
                            BottomComponent (
                              actionLeft: actionLeft,
                              actionRight: actionRight,
                              activity: actionIsActive
                            )
                          ]
                        )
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