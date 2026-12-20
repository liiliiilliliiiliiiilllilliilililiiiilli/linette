// Home page - Drawer

import 'package:flutter/material.dart';
import 'widgets/bottom/bottom.dart';
import 'widgets/main/main.dart';
import 'widgets/top/top.dart';



class DrawerComponent extends Drawer {

  const DrawerComponent ({
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      const Drawer (
        shape: RoundedRectangleBorder (
          borderRadius: BorderRadius.zero
        ),
        child: Column (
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