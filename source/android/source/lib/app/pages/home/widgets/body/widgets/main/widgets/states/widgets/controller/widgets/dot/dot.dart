// Home page - Body - Main - States - Controller - Dot

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'models/type/type.dart';



class Dot extends StatelessWidget {

  final DotType type;
  final bool isActive;


  const Dot ({
    super.key,
    required this.type,
    required this.isActive
  });


  @override Widget build (BuildContext context) {

    final Color colorBorder;
    final Color colorBackActive;
    final Color colorBackNotActive;


    switch (type) {

      case DotType.bypass:

        colorBorder = context.colors.controllerIndicatorBypassBorder;
        colorBackActive = context.colors.controllerIndicatorBypassActiveBack;
        colorBackNotActive = context.colors.controllerIndicatorBypassNotActiveBack;

        break;

      case DotType.platform:

        colorBorder = context.colors.controllerIndicatorPlatformBorder;
        colorBackActive = context.colors.controllerIndicatorPlatformActiveBack;
        colorBackNotActive = context.colors.controllerIndicatorPlatformNotActiveBack;

        break;

      case DotType.exchange:

        colorBorder = context.colors.controllerIndicatorExchangeBorder;
        colorBackActive = context.colors.controllerIndicatorExchangeActiveBack;
        colorBackNotActive = context.colors.controllerIndicatorExchangeNotActiveBack;

        break;

      case DotType.decentralization:

        colorBorder = context.colors.controllerIndicatorDecentralizationBorder;
        colorBackActive = context.colors.controllerIndicatorDecentralizationActiveBack;
        colorBackNotActive = context.colors.controllerIndicatorDecentralizationNotActiveBack;

        break;

      case DotType.spam:

        colorBorder = context.colors.controllerIndicatorSpamBorder;
        colorBackActive = context.colors.controllerIndicatorSpamActiveBack;
        colorBackNotActive = context.colors.controllerIndicatorSpamNotActiveBack;

        break;

    }


    final Color colorBack;


    colorBack = isActive
      ? colorBackActive
      : colorBackNotActive;


    return (

      AnimatedContainer (
        key: ValueKey (context.colors),
        duration: const Duration (
          milliseconds: 250
        ),
        curve: Curves.easeOut,
        width: 16,
        height: 16,
        decoration: BoxDecoration (
          shape: BoxShape.circle,
          border: Border.all (
            width: 2,
            color: colorBorder
          ),
          color: colorBack
        )
      )

    );

  }

}