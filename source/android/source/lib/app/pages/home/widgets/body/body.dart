// Home page - Body

import 'package:flutter/material.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/pages/control/control.dart';
import 'package:linette/app/widgets/swiper/swiper.dart';
import 'widgets/background/background.dart';
import 'widgets/bottom/bottom.dart';
import 'widgets/easteregg/easteregg.dart';
import 'widgets/main/main.dart';



class BodyComponent extends StatelessWidget {

  const BodyComponent ({
    super.key
  });


  @override Widget build (BuildContext context) {

    void onSwipeLeft () {

      context.methods.openDrawer (context);

    }


    void onSwipeRight () {

      if (context.methods.isCurrentPageActive (context) && !context.methods.isDrawerOpened (context)) {

        context.methods.navigateTo (context, ControlPage.address);

      }

    }


    return (

      SwiperComponent (
        onSwipeLeft: onSwipeLeft,
        onSwipeRight: onSwipeRight,
        child: const Stack (
          clipBehavior: Clip.none,
          children: [
            Background (),
            Column (
              children: [
                Main (),
                Bottom ()
              ]
            ),
            Positioned (
              top: 0,
              left: 0,
              right: 0,
              child: EasterEgg ()
            )
          ]
        )
      )

    );

  }

}