// Welcome page - Body

import 'package:flutter/material.dart';
import 'widgets/bottom/bottom.dart';
import 'widgets/main/main.dart';
import 'widgets/top/top.dart';



class BodyComponent extends StatelessWidget {

  const BodyComponent ({
    super.key
  });


  @override Widget build (BuildContext context) {

    const double maxContentWidth = 560;


    return (

      Stack (
        children: [
          Positioned (
            top: -1.5 * (kToolbarHeight + 10),
            left: 0,
            right: 0,
            bottom: 0,
            child: LayoutBuilder (
              builder: (BuildContext context, BoxConstraints constraints) {
                final double verticalPadding = (constraints.maxHeight < 640)
                  ? 40
                  : 75;
                return (
                  SingleChildScrollView (
                    child: ConstrainedBox (
                      constraints: BoxConstraints (
                        minHeight: constraints.maxHeight
                      ),
                      child: Padding (
                        padding: EdgeInsets.symmetric (
                          vertical: verticalPadding
                        ),
                        child: Column (
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ConstrainedBox (
                              constraints: const BoxConstraints (
                                maxWidth: maxContentWidth
                              ),
                              child: const Top ()
                            ),
                            ConstrainedBox (
                              constraints: const BoxConstraints (
                                maxWidth: maxContentWidth
                              ),
                              child: const Main ()
                            ),
                            ConstrainedBox (
                              constraints: const BoxConstraints (
                                maxWidth: maxContentWidth
                              ),
                              child: const Bottom ()
                            )
                          ]
                        )
                      )
                    )
                  )
                );
              }
            )
          )
        ]
      )

    );

  }

}