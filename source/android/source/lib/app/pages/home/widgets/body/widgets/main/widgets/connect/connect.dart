// Home page - Body - Main - Connect

import 'package:flutter/material.dart';
import 'widgets/connectionbutton/connectionbutton.dart';
import 'widgets/taphint/taphint.dart';
import 'widgets/chooseconnectionbutton/chooseconnectionbutton.dart';



class Connect extends StatelessWidget {

  const Connect ({
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      const Column (
        children: [
          ConnectionButton (),
          SizedBox (
            height: 10
          ),
          TapHint (),
          SizedBox (
            height: 18
          ),
          ChooseConnectionButton (),
          SizedBox (
            height: 8
          )
        ]
      )

    );

  }

}