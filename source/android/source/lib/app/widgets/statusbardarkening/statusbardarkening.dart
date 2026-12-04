// Status bar darkening global widget

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';



class StatusBarDarkening extends StatelessWidget {

  const StatusBarDarkening ({
    super.key
  });


  @override Widget build (BuildContext context) {

    final double heightStatusBar = MediaQuery.viewPaddingOf(context).top;


    if (heightStatusBar <= 0) {

      return const SizedBox.shrink ();

    }


    return (

      IgnorePointer (
        child: Container (
          height: heightStatusBar,
          color: context.colors.appBarBack.withAlpha (192)
        )
      )

    );

  }

}