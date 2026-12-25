// Methods module - Setup orientation

import 'dart:ui';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:linette/app/modules/methods/methods.dart';



extension SetupOrientationExtension on AppMethods {

  Future <void> setupOrientation () async {

    final FlutterView view = WidgetsBinding.instance.platformDispatcher.views.first;

    final double shortestSideDp = (view.physicalSize.shortestSide / view.devicePixelRatio);

    final bool isTablet = (shortestSideDp >= 600);


    await SystemChrome.setPreferredOrientations (
      isTablet
        ? DeviceOrientation.values
        : [
          DeviceOrientation.portraitUp
        ]
    );

  }

}