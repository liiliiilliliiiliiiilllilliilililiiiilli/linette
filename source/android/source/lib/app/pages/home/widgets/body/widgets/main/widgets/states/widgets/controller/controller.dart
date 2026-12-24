// Home page - Body - Main - States - Controller

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/settings/settings.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/menus/controller/controller.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';
import 'widgets/dot/dot.dart';
import 'widgets/dot/models/type/type.dart';



class Controller extends HookConsumerWidget {

  const Controller ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final bool isBypassEnabled = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.isBypassEnabled ?? false));
    final bool isPlatformEnabled = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.isPlatformEnabled ?? false));
    final bool isExchangeEnabled = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.isExchangeEnabled ?? false));
    final bool isDecentralizationEnabled = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.isDecentralizationEnabled ?? false));
    final bool isSpamEnabled = ref.watch (settingsProvider.select ((s) => s.valueOrNull?.isSpamEnabled ?? false));


    final ValueNotifier <bool> isPressed = useState (false);


    Future <void> onPress () async {

      await context.methods.openMenu (
        context,
        ref,
        menu: const ControllerMenu (),
        targetAnchor: Alignment.topCenter,
        followerAnchor: Alignment.bottomCenter,
        offsetStartPoint: Alignment.bottomCenter,
        offset: const Offset (0, -7)
      );

    }


    return (

      Presser (
        onPress: onPress,
        isPressed: isPressed,
        child: PresserAnimator (
          isPressed: isPressed,
          scaleRate: 0.9625,
          child: Padding (
            padding: const EdgeInsets.all (8),
            child: ClipRRect (
              borderRadius: BorderRadius.circular (100),
              child: BackdropFilter (
                filter: ImageFilter.blur (
                  sigmaX: 150,
                  sigmaY: 150
                ),
                child: IntrinsicWidth (
                  child: Container (
                    alignment: Alignment.center,
                    height: 25,
                    padding: const EdgeInsets.all (4),
                    decoration: BoxDecoration (
                      border: Border.all (
                        width: 2,
                        color: context.colors.controllerBorder
                      ),
                      borderRadius: BorderRadius.circular (100),
                      color: context.colors.controllerBack
                    ),
                    child: Row (
                      mainAxisSize: MainAxisSize.min,
                      spacing: 4,
                      children: [
                        Dot (
                          type: DotType.bypass,
                          isActive: isBypassEnabled
                        ),
                        Dot (
                          type: DotType.platform,
                          isActive: isPlatformEnabled
                        ),
                        Dot (
                          type: DotType.exchange,
                          isActive: isExchangeEnabled
                        ),
                        Dot (
                          type: DotType.decentralization,
                          isActive: isDecentralizationEnabled
                        ),
                        Dot (
                          type: DotType.spam,
                          isActive: isSpamEnabled
                        )
                      ]
                    )
                  )
                )
              )
            )
          )
        )
      )

    );

  }

}