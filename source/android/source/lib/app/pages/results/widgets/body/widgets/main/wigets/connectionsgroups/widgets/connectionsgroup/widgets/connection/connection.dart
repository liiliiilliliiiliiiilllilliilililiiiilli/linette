// Results page - Body - Main - Connections groups - Connections group - Connection

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/pages/results/widgets/body/widgets/main/wigets/connectionsgroups/widgets/connectionsgroup/widgets/connection/widgets/credentials/credentials.dart';
import 'package:linette/app/pages/results/widgets/body/widgets/main/wigets/connectionsgroups/widgets/connectionsgroup/widgets/connection/widgets/stats/stats.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';



class Connection extends HookWidget {

  final String flag;
  final String country;
  final String parameters;
  final String price;


  const Connection ({
    super.key,
    required this.flag,
    required this.country,
    required this.parameters,
    required this.price
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> isPressed = useState (false);


    void onPress () {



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
              right: 32 + 4 - 4,
              bottom: 14 - 4
            ),
            decoration: BoxDecoration (
              borderRadius: BorderRadius.circular (16),
              color: context.colors.connectionBack,
              border: Border.all (
                width: 2,
                color: context.colors.connectionUserBorder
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