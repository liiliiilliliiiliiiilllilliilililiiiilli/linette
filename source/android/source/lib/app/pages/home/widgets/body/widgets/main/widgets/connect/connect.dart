// Home page - Body - Main - Connect

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'widgets/chooseconnectionbutton/chooseconnectionbutton.dart';
import 'widgets/connectionbutton/connectionbutton.dart';
import 'widgets/taphint/taphint.dart';



class Connect extends ConsumerWidget {

  const Connect ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ConnectionStatus status = ref.watch (connectionProvider);


    final bool isConnecting = (status == ConnectionStatus.connecting);


    const double gapAfterButton = 10;
    const double hintHeight = 23;
    const double gapAfterHint = 18;
    const double chooseHeight = 29 + 8 * 2;
    const double gapAfterChoose = 8;

    const double hiddenHeight = (gapAfterButton + hintHeight + gapAfterHint + chooseHeight + gapAfterChoose);


    return (

      FittedBox (
        fit: BoxFit.scaleDown,
        child: Column (
          children: [
            AnimatedContainer (
              duration: const Duration (
                milliseconds: 300
              ),
              curve: Curves.easeInOut,
              transform: Matrix4.translationValues (
                0,
                isConnecting
                  ? (hiddenHeight / 2)
                  : 0,
                0
              ),
              child: const FittedBox (
                fit: BoxFit.scaleDown,
                child: ConnectionButton ()
              )
            ),
            const SizedBox (
              height: gapAfterButton
            ),
            const TapHint (),
            const SizedBox (
              height: gapAfterHint
            ),
            const ChooseConnectionButton (),
            const SizedBox (
              height: gapAfterChoose
            )
          ]
        )
      )

    );

  }

}