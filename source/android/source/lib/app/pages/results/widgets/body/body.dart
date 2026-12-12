// Results page - Body

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/widgets/swiper/swiper.dart';
import 'widgets/liner/liner.dart';
import 'widgets/main/main.dart';
import 'widgets/search/search.dart';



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
            top: 30
          ),
          color: context.colors.bodyBack,
          child: Column (
            children: [
              const SearchComponent (),
              const SizedBox (
                height: 16
              ),
              const LinerComponent (),
              const SizedBox (
                height: 8
              ),
              Expanded (
                child: MainComponent (
                  scrollController: scrollController
                )
              )
            ]
          )
        )
      )

    );

  }

}