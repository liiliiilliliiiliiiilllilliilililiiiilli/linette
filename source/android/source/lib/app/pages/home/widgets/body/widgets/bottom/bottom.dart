// Home page - Body - Bottom

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/theme/theme.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/windows/hint/hint.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';



class Bottom extends HookConsumerWidget {

  const Bottom ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final AppTheme? themeState = ref.watch(themeProvider).valueOrNull;


    final ValueNotifier <bool> isPressed = useState (false);


    Future <void> onPress () async {

      final BuildContext contextRoot = Navigator.of(context, rootNavigator: true).context;

      final ProviderContainer container = ProviderScope.containerOf (contextRoot);


      await context.methods.openWindow (
        context,
        container,
        window: const HintWindow ()
      );

    }


    bool isInDeadZone (double localY) {

      const double componentHeight = 80;
      const double deadZoneHeight = 9.5;


      final bool isInDeadZone = (localY > (componentHeight - deadZoneHeight));


      return isInDeadZone;

    }


    void onTapDown (TapDownDetails details) {

      if (!isInDeadZone (details.localPosition.dy)) {

        isPressed.value = true;

      }

    }


    void onTapUp (TapUpDetails details) {

      isPressed.value = false;

      if (!isInDeadZone (details.localPosition.dy)) {

        onPress ();

      }

    }


    void onPanDown (DragDownDetails details) {

      if (!isInDeadZone (details.localPosition.dy)) {

        isPressed.value = true;

      }

    }


    final double translationYValue = isPressed.value
      ? -1
      : 0;


    final Color colorText_1 = (
      (themeState == AppTheme.darkGreenRegular) ||
      (themeState == AppTheme.darkGreenHalloween) ||
      (themeState == AppTheme.darkGreenNewYear) ||
      (themeState == AppTheme.darkGreenValentine) ||
      (themeState == AppTheme.darkGreenEaster)
    )
      ? context.colors.bottomBarTextPrime
      : context.colors.bottomBarText;


    return (

      Presser (
        onPress: onPress,
        isPressed: isPressed,
        onTapDown: onTapDown,
        onTapUp: onTapUp,
        onPanDown: onPanDown,
        child: ClipRect (
          child: BackdropFilter (
            filter: ImageFilter.blur (
              sigmaX: 150,
              sigmaY: 150
            ),
            child: Container (
              width: double.infinity,
              height: 80,
              padding: const EdgeInsets.symmetric (
                horizontal: 25,
                vertical: 8
              ),
              decoration: BoxDecoration (
                border: Border (
                  top: BorderSide (
                    width: 2,
                    color: context.colors.bottomBarBorder
                  )
                ),
                color: context.colors.bottomBarBack
              ),
              child: PresserAnimator (
                isPressed: isPressed,
                scaleRate: 0.975,
                child: AnimatedContainer (
                  duration: const Duration (
                    milliseconds: 80
                  ),
                  transform: Matrix4.translationValues (0, translationYValue, 0),
                  child: Transform.translate (
                    offset: const Offset (0, 1),
                    child: Center (
                      child: LayoutBuilder (
                        builder: (BuildContext context, BoxConstraints constraints) {
                          return (
                            FittedBox (
                              fit: BoxFit.scaleDown,
                              child: ConstrainedBox (
                                constraints: BoxConstraints (
                                  maxWidth: constraints.maxWidth
                                ),
                                child: Text.rich (
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle (
                                    fontFamily: context.fonts.archivo,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15.75
                                  ),
                                  TextSpan (
                                    children: [
                                      TextSpan (
                                        text: context.texts.pageHomeBodyBottomBar_1,
                                        style: TextStyle (
                                          color: colorText_1
                                        )
                                      ),
                                      TextSpan (
                                        text: context.texts.pageHomeBodyBottomBar_2,
                                        style: TextStyle (
                                          color: context.colors.bottomBarText
                                        )
                                      )
                                    ]
                                  )
                                )
                              )
                            )
                          );
                        }
                      )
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