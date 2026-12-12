// Published page - Body - Header scrolling

import 'package:flutter/material.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/pages/home/home.dart';
import 'package:linette/app/widgets/action/action.dart';
import 'package:linette/app/widgets/connectionsgraphblock/connectionsgraphblock.dart';
import 'package:linette/app/widgets/hint/hint.dart';
import 'package:linette/app/widgets/stats/stats.dart';
import 'package:linette/app/widgets/stats/widgets/stata/stata.dart';
import 'package:linette/app/widgets/stats/widgets/stata/models/quality/quality.dart';



class HeaderScrolling extends StatelessWidget {

  const HeaderScrolling ({
    super.key
  });


  @override Widget build (BuildContext context) {

    void onPressAction () {

      context.methods.navigateBackUntil (context, HomePage.address);

    }


    return (

      Column (
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding (
            padding: const EdgeInsets.symmetric (
              horizontal: 12
            ),
            child: ConnectionsGraphBlock (
              title: context.texts.pageControlBodyArsenalBlocksSpamTitle,
              onPress: () {}
            )
          ),
          const SizedBox (
            height: 16
          ),
          Hint (context.texts.pagePublishedBodyHint),
          const SizedBox (
            height: 16
          ),
          Stats ([
            Stata (
              name: context.texts.pagePublishedBodyStats_1_Name,
              value: context.texts.pagePublishedBodyStats_1_Value,
              valueQuality: StataQuality.good
            ),
            Stata (
              name: context.texts.pagePublishedBodyStats_2_Name,
              value: context.texts.pagePublishedBodyStats_2_Value,
              valueQuality: StataQuality.good
            ),
            Stata (
              name: context.texts.pagePublishedBodyStats_3_Name,
              value: context.texts.pagePublishedBodyStats_3_Value,
              valueQuality: StataQuality.medium
            ),
            Stata (
              name: context.texts.pagePublishedBodyStats_4_Name,
              value: context.texts.pagePublishedBodyStats_4_Value,
              valueQuality: StataQuality.medium
            ),
            Stata (
              name: context.texts.pagePublishedBodyStats_5_Name,
              value: context.texts.pagePublishedBodyStats_5_Value,
              valueQuality: StataQuality.medium
            )
          ]),
          const SizedBox (
            height: 16
          ),
          ActionComponent (
            context.texts.pagePublishedBodyAction,
            onPress: onPressAction
          ),
          const SizedBox (
            height: 32
          )
        ]
      )

    );

  }

}