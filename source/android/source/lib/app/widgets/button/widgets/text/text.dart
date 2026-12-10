// Button global widget - Text

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';



class TextComponent extends StatelessWidget {

  final String text;
  final bool isAnimated;
  final Duration duration;
  final Curve curve;


  const TextComponent (
    this.text, {
    super.key,
    required this.isAnimated,
    required this.duration,
    required this.curve
  });


  static TextStyle styleOf (BuildContext context) {

    return (

      TextStyle (
        fontFamily: context.fonts.archivo,
        fontWeight: FontWeight.w600,
        fontSize: 16,
        color: context.colors.buttonText
      )

    );

  }


  @override Widget build (BuildContext context) {

    final int? maxLines = isAnimated
      ? 1
      : null;


    final bool? softWrap = isAnimated
      ? false
      : null;


    return (

      (!isAnimated) ? (
        Text (
          text,
          maxLines: maxLines,
          softWrap: softWrap,
          style: styleOf (context)
        )
      ) : (
        AnimatedSize (
          duration: duration,
          curve: curve,
          alignment: Alignment.centerRight,
          clipBehavior: Clip.none,
          child: AnimatedSwitcher (
            duration: duration,
            switchInCurve: curve,
            switchOutCurve: curve,
            transitionBuilder: (Widget child, Animation <double> animation) {
              return (
                FadeTransition (
                  opacity: animation,
                  child: child
                )
              );
            },
            layoutBuilder: (Widget? currentChild, List <Widget> previousChildren) {
              return (
                Stack (
                  alignment: Alignment.centerRight,
                  clipBehavior: Clip.none,
                  children: [
                    for (final Widget child in previousChildren) (  // Уходящий текст не задает ширину кнопки
                      Positioned (
                        right: 0,
                        top: 0,
                        bottom: 0,
                        child: IgnorePointer (
                          child: ExcludeSemantics (
                            child: child
                          )
                        )
                      )
                    ),
                    if (currentChild != null) (
                      currentChild
                    )
                  ]
                )
              );
            },
            child: KeyedSubtree (
              key: ValueKey <String> (text),
              child: Text (
                text,
                maxLines: maxLines,
                softWrap: softWrap,
                style: styleOf (context)
              )
            )
          )
        )
      )

    );

  }

}