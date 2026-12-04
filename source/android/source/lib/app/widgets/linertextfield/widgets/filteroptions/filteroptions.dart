// Liner text field global widget - Filter options

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'widgets/filteroption/filteroption.dart';



class FilterOptions extends StatelessWidget {

  final List <FilterOption> options;


  const FilterOptions (
    this.options, {
    super.key
  });


  @override Widget build (BuildContext context) {

    const EdgeInsets contentPadding = EdgeInsets.all (8);


    return (

      Stack (
        children: [
          LayoutBuilder (
            builder: (BuildContext context, BoxConstraints constraints) {
              final double minWidth = constraints.hasBoundedWidth
                ? (constraints.maxWidth - contentPadding.horizontal).clamp(0, double.infinity)
                : 0;
              return (
                SingleChildScrollView (
                  scrollDirection: Axis.horizontal,
                  padding: contentPadding,
                  child: ConstrainedBox (
                    constraints: BoxConstraints (
                      minWidth: minWidth
                    ),
                    child: Row (
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: options
                    )
                  )
                )
              );
            }
          ),
          Positioned (
            width: 14,
            top: 0,
            left: 0,
            bottom: 0,
            child: IgnorePointer (
              child: Container (
                decoration: BoxDecoration (
                  gradient: LinearGradient (
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      context.colors.filterOptionsShadowInsise,
                      context.colors.filterOptionsShadowInsise.withAlpha (0)
                    ]
                  )
                )
              )
            )
          ),
          Positioned (
            width: 14,
            top: 0,
            right: 0,
            bottom: 0,
            child: IgnorePointer (
              child: Container (
                decoration: BoxDecoration (
                  gradient: LinearGradient (
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                    colors: [
                      context.colors.filterOptionsShadowInsise,
                      context.colors.filterOptionsShadowInsise.withAlpha (0)
                    ]
                  )
                )
              )
            )
          )
        ]
      )

    );

  }

}