// Welcome page - Body - Top

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/texts/texts.dart';



class Top extends HookWidget {

  const Top ({
    super.key
  });


  @override Widget build (BuildContext context) {

    const double common = 7.5;
    const double speed = 1.25;
    const double periodicity = 1.5;
    const double glowWidth = 0.32;


    final AnimationController animationController = useAnimationController (
      duration: Duration (milliseconds: (common * 4 / speed / periodicity * 1000).round()),
      initialValue: 0.32
    );


    useEffect (() {

      animationController.repeat ();


      return null;

    }, [animationController]);


    final Color colorText = context.colors.bodyTitleText;
    final Color colorShadow = context.colors.bodyTitleShadow;


    return (

      Column (
        children: [
          Text.rich (
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            TextSpan (
              style: TextStyle (
                fontFamily: context.fonts.fredoka,
                fontWeight: FontWeight.w600,
                fontSize: 41
              ),
              children: [
                TextSpan (
                  text: context.texts.pageWelcomeBodyTopTitleDot,
                  style: TextStyle (
                    fontWeight: FontWeight.w500,
                    color: context.colors.bodyTitleElement
                  )
                ),
                WidgetSpan (
                  alignment: PlaceholderAlignment.middle,
                  child: RepaintBoundary (
                    child: AnimatedBuilder (
                      animation: animationController,
                      child: Text (
                        context.texts.pageWelcomeBodyTopTitle,
                        style: TextStyle (
                          fontFamily: context.fonts.fredoka,
                          fontWeight: FontWeight.w600,
                          fontSize: 41,
                          color: colorText
                        )
                      ),
                      builder: (BuildContext context, Widget? child) {
                        final double transformValue = ((common * (1 - animationController.value) * 2.5 * speed / periodicity) - 0.5);
                        return (
                          ShaderMask (
                            blendMode: BlendMode.srcIn,
                            shaderCallback: (bounds) {
                              return (
                                LinearGradient(
                                  begin: const Alignment (1, 0),
                                  end: const Alignment (-1, 0),
                                  stops: [
                                    (transformValue - glowWidth).clamp(0, 1),
                                    transformValue.clamp (0, 1),
                                    (transformValue + glowWidth).clamp(0, 1)
                                  ],
                                  colors: [
                                    colorText,
                                    colorShadow,
                                    colorText
                                  ]
                                ).createShader(bounds)
                              );
                            },
                            child: child
                          )
                        );
                      }
                    )
                  )
                ),
                TextSpan (
                  text: context.texts.pageWelcomeBodyTopTitleDot,
                  style: TextStyle (
                    fontWeight: FontWeight.w500,
                    color: context.colors.bodyTitleElement
                  )
                )
              ]
            )
          ),
          Container (
            alignment: Alignment.center,
            height: 31,
            child: Text (
              context.texts.pageWelcomeBodyTopSubtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle (
                fontFamily: context.fonts.archivo,
                fontWeight: FontWeight.w500,
                fontSize: 20,
                color: context.colors.bodyTitleText
              )
            )
          )
        ]
      )

    );

  }

}