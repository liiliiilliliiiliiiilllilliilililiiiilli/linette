// Home page - Drawer - Main - Account option

import 'package:flutter/material.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/windows/account/account.dart';
import 'package:linette/app/widgets/draweroption/draweroption.dart';



class AccountOption extends StatelessWidget {

  const AccountOption ({
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      DrawerOption (
        context.texts.pageHomeDrawerCenterAccount,
        iconLeft: context.icons.drawerOptionLeftAccount,
        window: const AccountWindow ()
      )

    );

  }

}