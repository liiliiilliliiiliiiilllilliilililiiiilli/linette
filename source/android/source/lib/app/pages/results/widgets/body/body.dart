// Results page - Body

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/pages/results/widgets/body/widgets/liner/liner.dart';
import 'package:linette/app/pages/results/widgets/body/widgets/main/main.dart';
import 'package:linette/app/pages/results/widgets/body/widgets/search/search.dart';
import 'package:linette/app/widgets/swiper/swiper.dart';



class BodyComponent extends HookConsumerWidget {

  final ScrollController scrollController;


  const BodyComponent ({
    super.key,
    required this.scrollController
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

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
            spacing: 16,
            children: [
              const SearchComponent (),
              const LinerComponent (),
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