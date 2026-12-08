// Saved page - Body - Header scrolling

import 'package:flutter/material.dart';
import 'package:linette/app/widgets/hint/hint.dart';
import 'package:linette/app/widgets/stats/stats.dart';
import 'widgets/action/action.dart';



class HeaderScrolling extends StatelessWidget {

  const HeaderScrolling ({
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      const Column (
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Hint (),
          SizedBox (
            height: 16
          ),
          Stats (),
          SizedBox (
            height: 16
          ),
          ActionComponent (),
          SizedBox (
            height: 32
          )
        ]
      )

    );

  }

}