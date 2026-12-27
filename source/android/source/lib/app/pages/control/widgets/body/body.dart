// Control page - Body

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/widgets/swiper/swiper.dart';
import 'widgets/arsenalblocks/arsenalblocks.dart';
import 'widgets/connectionsblocks/connectionsblocks.dart';
import 'widgets/search/search.dart';
import 'widgets/sortingtips/sortingtips.dart';



class BodyComponent extends StatelessWidget {

  const BodyComponent ({
    super.key
  });


  @override Widget build (BuildContext context) {

    void onSwipeLeft () {

      context.methods.navigateBack (context);

    }


    return (

      SwiperComponent (
        onSwipeLeft: onSwipeLeft,
        child: Container (
          padding: const EdgeInsets.only (
            top: 20,
            bottom: 40 + 16
          ),
          color: context.colors.bodyBack,
          child: LayoutBuilder (
            builder: (BuildContext context, BoxConstraints constraints) {
              return (
                SingleChildScrollView (
                  child: ConstrainedBox (
                    constraints: BoxConstraints (
                      minHeight: constraints.maxHeight
                    ),
                    child: const Column (
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column (
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding (
                              padding: EdgeInsets.symmetric (
                                horizontal: 12
                              ),
                              child: ArsenalBlocks ()
                            ),
                            SizedBox (
                              height: 16 * 2
                            ),
                            Search (),
                            SizedBox (
                              height: 16 * 1.5
                            ),
                            Padding (
                              padding: EdgeInsets.symmetric (
                                horizontal: 12
                              ),
                              child: ConnectionsBlocks ()
                            )
                          ]
                        ),
                        Padding (
                          padding: EdgeInsets.symmetric (
                            horizontal: 12
                          ),
                          child: SortingTips ()
                        ),
                        SizedBox.shrink ()
                      ]
                    )
                  )
                )
              );
            }
          )
        )
      )

    );

  }

}