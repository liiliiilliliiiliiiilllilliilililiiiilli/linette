// Home page - Body - Main - Connect - Connection button

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';



class ConnectionButton extends HookConsumerWidget {

  const ConnectionButton ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ConnectionNotifier connectionNotifier = ref.read (connectionProvider.notifier);

    final GlobalKey anchorKey = ref.read (connectionAnchorKeyProvider);


    final ValueNotifier <bool> isPressed = useState (false);


    void onPress () {

      connectionNotifier.toggle ();

    }


    final Offset offset;
    final double blurRadius;
    final double spreadRadius;


    switch (isPressed.value) {

      case true:

        offset = const Offset (0, 5 * 0.825);
        blurRadius = 8 * 0.825;
        spreadRadius = 2.5 * 0.825;

        break;

      case false:

        offset = const Offset (0, 5);
        blurRadius = 8;
        spreadRadius = 2.5;

        break;

    }


    return (

      Stack (
        children: [
          Transform.translate (
            offset: const Offset (0, 8),
            child: Center (
              child: PresserAnimator (
                isPressed: isPressed,
                child: Opacity (
                  opacity: 0.9,
                  child: SizedBox (
                    key: anchorKey,
                    width: 225,
                    height: 225,
                    child: Stack (
                      clipBehavior: Clip.none,
                      children: [
                        AnimatedContainer (
                          duration: const Duration (
                            milliseconds: 80
                          ),
                          decoration: BoxDecoration (
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow (
                                blurRadius: blurRadius,
                                spreadRadius: spreadRadius,
                                offset: offset,
                                color: context.colors.buttonConnectShadow
                              )
                            ]
                          )
                        ),
                        AnimatedContainer (
                          duration: const Duration (
                            milliseconds: 80
                          ),
                          decoration: const BoxDecoration (
                            shape: BoxShape.circle
                          ),
                          child: ClipOval (
                            child: Container (
                              padding: const EdgeInsets.all (32),
                              decoration: BoxDecoration (
                                shape: BoxShape.circle,
                                border: Border.all (
                                  width: 4,
                                  color: context.colors.buttonConnectBorder
                                ),
                                color: context.colors.buttonConnectBack
                              ),
                              child: Padding (
                                padding: const EdgeInsets.all (1.75),
                                child: SvgPicture.asset (
                                  context.icons.buttonConnect,
                                  width: 256,
                                  height: 256,
                                  colorFilter: ColorFilter.mode (
                                    context.colors.buttonConnectIcon,
                                    BlendMode.srcIn
                                  )
                                )
                              )
                            )
                          )
                        )
                      ]
                    )
                  )
                )
              )
            )
          ),
          Center (
            child: ClipOval (
              child: Presser (
                onPress: onPress,
                isPressed: isPressed,
                child: const SizedBox (
                  width: 225 + 16,
                  height: 225 + 16
                )
              )
            )
          )
        ]
      )

    );

  }

}