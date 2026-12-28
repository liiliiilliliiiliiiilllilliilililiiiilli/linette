// Connections group own global widget - Connections group - Connection - Credentials

import 'package:flutter/material.dart';
import 'widgets/flag/flag.dart';
import 'widgets/name/name.dart';



class Credentials extends StatelessWidget {

  final String flag;
  final String name;


  const Credentials ({
    super.key,
    required this.flag,
    required this.name
  });


  @override Widget build (BuildContext context) {

    return (

      Row (
        spacing: 16,
        children: [
          Flag (flag),
          Flexible (
            child: Name (name)
          )
        ]
      )

    );

  }

}