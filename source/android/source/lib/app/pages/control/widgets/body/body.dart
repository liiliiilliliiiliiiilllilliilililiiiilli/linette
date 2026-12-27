// Control page - Body

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/widgets/swiper/swiper.dart';
import 'widgets/arsenalblocks/arsenalblocks.dart';
import 'widgets/connectionsblocks/connectionsblocks.dart';
import 'widgets/search/search.dart';
import 'widgets/tip/tip.dart';



class BodyComponent extends StatelessWidget {

  const BodyComponent ({
    super.key
  });


  @override Widget build (BuildContext context) {

    void onSwipeLeft () {

      context.methods.navigateBack (context);

    }


    const double maxBlocksWidth = 560;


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
                    child: Column (
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column (
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Center (
                              child: ConstrainedBox (
                                constraints: const BoxConstraints (
                                  maxWidth: maxBlocksWidth
                                ),
                                child: const Padding (
                                  padding: EdgeInsets.symmetric (
                                    horizontal: 12
                                  ),
                                  child: ArsenalBlocks ()
                                )
                              )
                            ),
                            const SizedBox (
                              height: 16 * 2
                            ),
                            const Search (
                              maxWidth: maxBlocksWidth
                            ),
                            const SizedBox (
                              height: 16 * 1.5
                            ),
                            Center (
                              child: ConstrainedBox (
                                constraints: const BoxConstraints (
                                  maxWidth: maxBlocksWidth
                                ),
                                child: const Padding (
                                  padding: EdgeInsets.symmetric (
                                    horizontal: 12
                                  ),
                                  child: ConnectionsBlocks ()
                                )
                              )
                            )
                          ]
                        ),
                        const Padding (
                          padding: EdgeInsets.symmetric (
                            horizontal: 12
                          ),
                          child: Tip ()
                        ),
                        const SizedBox.shrink ()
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