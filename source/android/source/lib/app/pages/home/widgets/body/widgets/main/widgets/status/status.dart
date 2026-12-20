// Home page - Body - Main - Status

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'widgets/connection/connection.dart';
import 'widgets/parameters/parameters.dart';



class Status extends ConsumerWidget {

  const Status ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ConnectionStatus status = ref.watch (connectionProvider);


    final double opacity = (status == ConnectionStatus.connected)
      ? 1
      : 0;


    return (

      Column (
        children: [
          const Connection (),
          SizedBox (
            height: 0,
            child: OverflowBox (
              alignment: Alignment.topCenter,
              maxHeight: 50,
              child: Padding (
                padding: const EdgeInsets.only (
                  top: 8
                ),
                child: AnimatedOpacity (
                  duration: const Duration (
                    milliseconds: 250
                  ),
                  curve: Curves.easeOut,
                  opacity: opacity,
                  child: const Parameters ()
                )
              )
            )
          )
        ]
      )

    );

  }

}