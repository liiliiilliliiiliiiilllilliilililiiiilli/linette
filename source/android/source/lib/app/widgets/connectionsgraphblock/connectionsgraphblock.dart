// Connections graph block global widget

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';



class ConnectionsGraphBlock extends HookConsumerWidget {

  final String title;
  final String value;
  final void Function () onPress;


  const ConnectionsGraphBlock ({
    super.key,
    required this.title,
    required this.value,
    required this.onPress
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ValueNotifier<bool> isPressed = useState (false);


    return (

      Presser (
        onPress: onPress,
        isPressed: isPressed,
        child: PresserAnimator (
          isPressed: isPressed,
          scaleRate: 0.985,
          child: Container (
            decoration: BoxDecoration (
              border: Border.all (
                width: 2,
                color: context.colors.connectionsGraphBlockBorder
              ),
              borderRadius: BorderRadius.circular (16),
              color: context.colors.connectionsGraphBlockBack
            ),
            padding: const EdgeInsets.only (
              top: 12,
              left: 16,
              right: 16 * 2,
              bottom: 12
            ),
            child: Row (
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column (
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    Text (
                      title,
                      style: TextStyle (
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        height: 1,
                        color: context.colors.connectionsGraphBlockTitle
                      )
                    )
                  ]
                )
              ]
            )
          )
        )
      )

    );

  }

}