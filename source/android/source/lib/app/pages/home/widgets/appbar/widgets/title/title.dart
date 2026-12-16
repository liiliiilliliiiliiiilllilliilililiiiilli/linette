// Home page - App bar - Title

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/texts/texts.dart';



class TitleComponent extends HookWidget {

  const TitleComponent ({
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


    return (

      IntrinsicWidth (
        child: Transform.translate (
          offset: const Offset (0, -2.75 / 1.5 + 0.25),
          child: Column (
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedBuilder (
                animation: animationController,
                child: Text (
                  context.texts.pageHomeAppBar,
                  style: TextStyle (
                    fontFamily: context.fonts.fredoka,
                    fontWeight: FontWeight.w600,
                    fontSize: 25,
                    color: context.colors.appBarTitleText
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
                              context.colors.appBarTitleText,
                              context.colors.appBarTitleShadow,
                              context.colors.appBarTitleText
                            ]
                          ).createShader(bounds)
                        );
                      },
                      child: child
                    )
                  );
                }
              ),
              Transform.translate (
                offset: const Offset (0, -0.5),
                child: Container (
                  height: 2.75,
                  decoration: BoxDecoration (
                    borderRadius: BorderRadius.circular (100),
                    color: context.colors.appBarTitleElement
                  )
                )
              )
            ]
          )
        )
      )

    );

  }

}