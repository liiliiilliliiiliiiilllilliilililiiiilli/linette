// Home page - Drawer

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'widgets/bottom/bottom.dart';
import 'widgets/main/main.dart';
import 'widgets/top/top.dart';



class DrawerComponent extends Drawer {

  const DrawerComponent ({
    super.key
  });


  @override Widget build (BuildContext context) {

    final double screenWidth = context.methods.getScreenWidth (context);

    final double drawerWidth = math.min (304, math.max (200, screenWidth - 56));


    return (

      Drawer (
        width: drawerWidth,
        shape: const RoundedRectangleBorder (
          borderRadius: BorderRadius.zero
        ),
        child: const Column (
          children: [
            Top (),
            Main (),
            Bottom ()
          ]
        )
      )

    );

  }

}