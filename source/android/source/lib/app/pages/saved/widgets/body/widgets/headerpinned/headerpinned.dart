// Saved page - Body - Header pinned

import 'package:flutter/material.dart';
import 'package:linette/app/widgets/listactions/listactions.dart';
import 'widgets/liner/liner.dart';



class HeaderPinned extends StatelessWidget {

  const HeaderPinned ({
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      const Column (
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LinerComponent (),
          SizedBox (
            height: 8 * 2
          ),
          ListActions ()
        ]
      )

    );

  }

}