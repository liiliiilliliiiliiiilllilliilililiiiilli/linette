// Home page - Body - Main - Status - Connection

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/providers/connection/connection.dart';



class Connection extends HookConsumerWidget {

  final double scale;


  const Connection ({
    super.key,
    required this.scale
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ConnectionStatus status = ref.watch (connectionProvider);


    final bool isConnecting = ((status == ConnectionStatus.connecting) || (status == ConnectionStatus.autoConnecting));


    const Duration switchDuration = Duration (milliseconds: 300);
    const Duration stepDuration = Duration (milliseconds: 350);  // Шаг появления одной точки
    const Duration dotDuration = Duration (milliseconds: 250);  // Плавность сдвига и раскрытия точки

    const int dotCount = 3;


    final ValueNotifier <int> step = useState (0);


    useEffect (() {

      if (!isConnecting) {

        step.value = 0;


        return null;

      }


      final Timer timer = Timer.periodic (stepDuration, (_) {

        step.value = ((step.value + 1) % (dotCount + 1));

      });


      return timer.cancel;

    }, [isConnecting]);


    final String text = switch (status) {

      ConnectionStatus.disconnected => context.texts.pageHomeBodyTopConnectionNotConnected,
      ConnectionStatus.connecting => context.texts.pageHomeBodyTopConnectionConnecting,
      ConnectionStatus.autoConnecting => context.texts.pageHomeBodyTopConnectionAutoConnecting,
      ConnectionStatus.connected => context.texts.pageHomeBodyTopConnectionConnected

    };


    final TextStyle style = TextStyle (
      fontFamily: context.fonts.archivo,
      fontWeight: FontWeight.w600,
      fontSize: 26.75 * scale,
      color: context.colors.status
    );


    final int visibleDots = (step.value == dotCount)
      ? 0
      : (step.value + 1);


    return (

      Container (
        alignment: Alignment.center,
        height: 40 * scale,
        child: Padding (
          padding: const EdgeInsets.symmetric (
            horizontal: 8
          ),
          child: AnimatedSwitcher (
            duration: switchDuration,
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            child: (isConnecting) ? (
              Row (
                key: ValueKey (status),
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text (
                    text,
                    maxLines: 1,
                    softWrap: false,
                    textAlign: TextAlign.center,
                    style: style
                  ),
                  for (int index = 0; index < dotCount; index++) (
                    AnimatedSize (
                      duration: dotDuration,
                      curve: Curves.easeInOut,
                      alignment: Alignment.centerLeft,
                      child: (index < visibleDots) ? (
                        Transform.translate (
                          offset: const Offset (0, 3),
                          child: Text (
                            '.',
                            maxLines: 1,
                            softWrap: false,
                            textAlign: TextAlign.center,
                            style: style
                          )
                        )
                      ) : (
                        const SizedBox.shrink ()
                      )
                    )
                  )
                ]
              )
            ) : (
              Text (
                text,
                key: ValueKey (status),
                maxLines: 1,
                softWrap: false,
                textAlign: TextAlign.center,
                style: style
              )
            )
          )
        )
      )

    );

  }

}