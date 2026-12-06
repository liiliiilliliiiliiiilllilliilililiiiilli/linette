// Results page - Body - Main - Connections groups - Connections group - Connection

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/pages/home/home.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';
import 'widgets/credentials/credentials.dart';
import 'widgets/stats/stats.dart';
import 'widgets/stats/models/quality/quality.dart';



class Connection extends HookConsumerWidget {

  final String flag;
  final String country;
  final String parameters;
  final Quality firstParameterQuality;
  final String price;


  const Connection ({
    super.key,
    required this.flag,
    required this.country,
    required this.parameters,
    required this.firstParameterQuality,
    required this.price
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ValueNotifier <bool> isPressed = useState (false);


    void onPress () {

      context.methods.freeze (ref);

      context.methods.navigateBackUntil (context, HomePage.address);

    }


    return (

      Presser (
        onPress: onPress,
        isPressed: isPressed,
        child: PresserAnimator (
          isPressed: isPressed,
          scaleRate: 0.975,
          child: Container (
            padding: const EdgeInsets.only (
              left: 16 + 4 - 4,
              top: 14 - 4,
              right: 16 + 4 - 4,
              bottom: 14 - 4
            ),
            decoration: BoxDecoration (
              borderRadius: BorderRadius.circular (16),
              color: context.colors.connectionBack,
              border: Border.all (
                width: 2,
                color: context.colors.connectionBorder
              )
            ),
            child: Row (
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Credentials (
                  flag: flag,
                  name: country
                ),
                Stats (
                  parameters: parameters,
                  firstParameterQuality: firstParameterQuality,
                  price: price
                )
              ]
            )
          )
        )
      )

    );

  }

}