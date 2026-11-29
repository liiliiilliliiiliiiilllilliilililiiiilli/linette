// Control page - Body

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/widgets/swiper/swiper.dart';
import 'widgets/arsenalblocks/arsenalblocks.dart';
import 'widgets/search/search.dart';
import 'widgets/connectionsblocks/connectionsblocks.dart';
import 'widgets/sortingtips/sortingtips.dart';
import 'widgets/publishbutton/publishbutton.dart';



class BodyComponent extends HookWidget {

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
            bottom: 16 * 2
          ),
          color: context.colors.bodyBack,
          child: const Column (
            children: [
              Padding (
                padding: EdgeInsets.symmetric (
                  horizontal: 12
                ),
                child: ArsenalBlocks ()
              ),
              SizedBox (
                height: 16 * 1.5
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
              ),
              Spacer (),
              Padding (
                padding: EdgeInsets.symmetric (
                  horizontal: 12
                ),
                child: SortingTips (),
              ),
              Spacer ()
              // PublishButton ()
            ]
          )
        )
      )

    );

  }

}