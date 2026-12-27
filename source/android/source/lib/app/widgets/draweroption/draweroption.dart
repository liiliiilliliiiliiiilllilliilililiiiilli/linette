// Drawer option global widget

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';



class DrawerOption extends HookWidget {

  final String iconLeft;
  final String text;
  final String? textRight;
  final Widget window;


  const DrawerOption (
    this.text, {
    super.key,
    required this.iconLeft,
    this.textRight,
    required this.window
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> isPressed = useState (false);


    void onPressCallbackBefore () {

      context.methods.navigateBack (context);

    }


    Future <void> onPress () async {

      final BuildContext contextRoot = Navigator.of(context, rootNavigator: true).context;

      final ProviderContainer container = ProviderScope.containerOf (contextRoot);


      await context.methods.openWindow (
        context,
        container,
        window: window,
        callbackBefore: onPressCallbackBefore
      );

    }


    double measure (BuildContext context, String value, double fontSize) {

      final TextPainter painter = TextPainter(
        text: TextSpan (
          text: value,
          style: TextStyle (
            fontFamily: context.fonts.archivo,
            fontWeight: FontWeight.w500,
            fontSize: fontSize
          )
        ),
        textDirection: Directionality.of (context),
        textScaler: MediaQuery.textScalerOf (context),
        maxLines: 1
      )..layout();


      final double width = painter.width;


      painter.dispose ();


      return width;

    }


    return (

      Presser (
        onPress: onPress,
        isPressed: isPressed,
        child: Padding (
          padding: const EdgeInsets.symmetric (
            horizontal: 8
          ),
          child: PresserAnimator (
            isPressed: isPressed,
            scaleRate: 0.97,
            child: Container (
              height: 45.75,
              padding: const EdgeInsets.symmetric (
                vertical: 10
              ),
              child: Row (
                children: [
                  SvgPicture.asset (
                    iconLeft,
                    width: 19,
                    height: 19,
                    colorFilter: ColorFilter.mode (
                      context.colors.drawerOptionIconLeft,
                      BlendMode.srcIn
                    )
                  ),
                  const SizedBox (
                    width: 12
                  ),
                  Expanded (
                    child: LayoutBuilder (
                      builder: (BuildContext context, BoxConstraints constraints) {
                        const double gap = 12;
                        final double rightWidth = (textRight != null)
                          ? (measure (context, textRight!, 17.5) + gap)
                          : (14 + gap);
                        return (
                          Row (
                            children: [
                              ConstrainedBox (
                                constraints: BoxConstraints (
                                  maxWidth: math.max (0, constraints.maxWidth - rightWidth)
                                ),
                                child: Text (
                                  text,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle (
                                    fontFamily: context.fonts.archivo,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 17.5,
                                    color: context.colors.drawerOptionText
                                  )
                                )
                              ),
                              Flexible (
                                child: Container ()
                              ),
                              if (textRight case final textRight?) (
                                Text (
                                  textRight,
                                  style: TextStyle (
                                    fontFamily: context.fonts.archivo,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 17.5,
                                    color: context.colors.drawerOptionTextValue
                                  )
                                )
                              )
                              else (
                                SvgPicture.asset (
                                  context.icons.drawerOptionRight,
                                  width: 14,
                                  height: 14,
                                  colorFilter: ColorFilter.mode (
                                    context.colors.drawerOptionIconRight,
                                    BlendMode.srcIn
                                  )
                                )
                              )
                            ]
                          )
                        );
                      }
                    )
                  )
                ]
              )
            )
          )
        )
      )

    );

  }

}