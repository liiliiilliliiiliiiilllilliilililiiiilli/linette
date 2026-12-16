// Home page - Drawer - Main - Accout option

import 'package:flutter/material.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/windows/accout/accout.dart';
import 'package:linette/app/widgets/draweroption/draweroption.dart';



class AccoutOption extends StatelessWidget {

  const AccoutOption ({
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      DrawerOption (
        context.texts.pageHomeDrawerCenterAccout,
        iconLeft: context.icons.drawerOptionLeftAccount,
        window: const AccoutWindow ()
      )

    );

  }

}