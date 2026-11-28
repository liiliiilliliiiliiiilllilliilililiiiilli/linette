// App wrapper global widget

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';



class AppWrapper extends StatelessWidget {

  final Widget child;


  const AppWrapper ({
    super.key,
    required this.child
  });


  @override Widget build (BuildContext context) {

    return (

      ProviderScope (
        child: child
      )

    );

  }

}