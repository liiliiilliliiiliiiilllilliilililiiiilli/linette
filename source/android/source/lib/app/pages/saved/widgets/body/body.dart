// Saved page - Body

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/widgets/swiper/swiper.dart';
import 'widgets/hint/hint.dart';
import 'widgets/stats/stats.dart';
import 'widgets/action/action.dart';
import 'widgets/liner/liner.dart';
// import 'widgets/main/main.dart';



class BodyComponent extends HookWidget {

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
            top: 30
          ),
          color: context.colors.bodyBack,
          child: const Column (
            spacing: 16,
            children: [
              Hint (),
              Stats (),
              ActionComponent (),
              LinerComponent (),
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