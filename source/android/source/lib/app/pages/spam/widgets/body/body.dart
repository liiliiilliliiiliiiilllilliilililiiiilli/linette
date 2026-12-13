// Spam page - Body

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/pages/home/home.dart';
import 'package:linette/app/widgets/action/action.dart';
import 'package:linette/app/widgets/arsenalgraphblock/arsenalgraphblock.dart';
import 'package:linette/app/widgets/arsenalgraphblock/models/accent/accent.dart';
import 'package:linette/app/widgets/hint/hint.dart';
import 'package:linette/app/widgets/stats/stats.dart';
import 'package:linette/app/widgets/stats/widgets/stata/stata.dart';
import 'package:linette/app/widgets/stats/widgets/stata/models/quality/quality.dart';
import 'package:linette/app/widgets/swiper/swiper.dart';



class BodyComponent extends StatelessWidget {

  const BodyComponent ({
    super.key
  });


  @override Widget build (BuildContext context) {

    void onSwipeLeft () {

      context.methods.navigateBack (context);

    }


    void onPressAction () {

      context.methods.navigateBackUntil (context, HomePage.address);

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
          child: Column (
            children: [
              ArsenalGraphBlock (
                accent: ArsenalGraphBlockAccent.spam,
                title: context.texts.pageSpamBodyArsenalGraphBlockTitle,
                graph: context.texts.pageSpamBodyArsenalGraphBlockGraph
              ),
              const SizedBox (
                height: 32
              ),
              Hint (context.texts.pageSpamBodyHint),
              const SizedBox (
                height: 16
              ),
              ActionComponent (
                context.texts.pageSpamBodyAction,
                onPress: onPressAction
              ),
              const SizedBox (
                height: 16
              ),
              Stats ([
                Stata (
                  name: context.texts.pageSpamBodyArsenalGraphBlockStata_1_Name,
                  value: context.texts.pageSpamBodyArsenalGraphBlockStata_1_Value,
                  valueQuality: StataQuality.good
                ),
                Stata (
                  name: context.texts.pageSpamBodyArsenalGraphBlockStata_2_Name,
                  value: context.texts.pageSpamBodyArsenalGraphBlockStata_2_Value,
                  valueQuality: StataQuality.good
                ),
                Stata (
                  name: context.texts.pageSpamBodyArsenalGraphBlockStata_3_Name,
                  value: context.texts.pageSpamBodyArsenalGraphBlockStata_3_Value,
                  valueQuality: StataQuality.medium
                ),
                Stata (
                  name: context.texts.pageSpamBodyArsenalGraphBlockStata_4_Name,
                  value: context.texts.pageSpamBodyArsenalGraphBlockStata_4_Value,
                  valueQuality: StataQuality.medium
                )
              ])
            ]
          )
        )
      )

    );

  }

}