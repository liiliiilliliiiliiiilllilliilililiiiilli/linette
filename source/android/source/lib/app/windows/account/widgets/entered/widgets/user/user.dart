// Account window - Entered - User

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';
import 'widgets/ava/ava.dart';
import 'widgets/data/data.dart';



class User extends HookWidget {

  final void Function () onPress;


  const User ({
    super.key,
    required this.onPress
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> isPressed = useState (false);


    return (

      Presser (
        onPress: onPress,
        isPressed: isPressed,
        child: PresserAnimator (
          isPressed: isPressed,
          scaleRate: 0.9825,
          child: const Row (
            spacing: 8 * 1.5,
            children: [
              Ava (),
              Expanded (
                child: Data ()
              )
            ]
          )
        )
      )

    );

  }

}