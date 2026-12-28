// Connections groups global widget - Connections group - User - Credentials

import 'package:flutter/material.dart';
import 'widgets/ava/ava.dart';
import 'widgets/name/name.dart';



class Credentials extends StatelessWidget {

  final String ava;
  final String name;


  const Credentials ({
    super.key,
    required this.ava,
    required this.name
  });


  @override Widget build (BuildContext context) {

    return (

      Row (
        spacing: 16,
        children: [
          Ava (ava),
          Flexible (
            child: Name (name)
          )
        ]
      )

    );

  }

}