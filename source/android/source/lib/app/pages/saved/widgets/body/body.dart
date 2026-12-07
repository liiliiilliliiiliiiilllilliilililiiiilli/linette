// Saved page - Body

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/widgets/swiper/swiper.dart';
import 'package:linette/app/widgets/hint/hint.dart';
import 'package:linette/app/widgets/stats/stats.dart';
import 'widgets/action/action.dart';
import 'widgets/liner/liner.dart';
// import 'widgets/main/main.dart';



class BodyComponent extends StatelessWidget {

  final ScrollController scrollController;


  const BodyComponent ({
    super.key,
    required this.scrollController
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
            top: 20
          ),
          color: context.colors.bodyBack,
          child: const Column (
            children: [
              Hint (),
              SizedBox (
                height: 16
              ),
              Stats (),
              SizedBox (
                height: 16
              ),
              ActionComponent (),
              SizedBox (
                height: 32
              ),
              LinerComponent ()
              // Expanded (
              //   child: MainComponent (
              //     scrollController: scrollController
              //   )
              // )
            ]
          )
        )
      )

    );

  }

}