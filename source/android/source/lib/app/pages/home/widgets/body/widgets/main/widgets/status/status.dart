// Home page - Body - Main - Status

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'package:linette/app/providers/network/network.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'widgets/connection/connection.dart';
import 'widgets/parameters/parameters.dart';



class Status extends ConsumerWidget {

  const Status ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ConnectionStatus status = ref.watch (connectionProvider);

    final bool hasInternet = ref.watch(networkProvider).valueOrNull ?? true;


    final bool isConnected = (status == ConnectionStatus.connected);

    final bool showNoConnection = ((status == ConnectionStatus.disconnected) && !hasInternet);


    double measure (BuildContext context, String value, double fontSize) {

      final TextPainter painter = TextPainter(
        text: TextSpan (
          text: value,
          style: TextStyle (
            fontFamily: context.fonts.archivo,
            fontWeight: FontWeight.w600,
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


    final double dotWidth = measure (context, '.', 26);


    final double connectionNatural = math.max (
      math.max (
        measure (context, context.texts.pageHomeBodyTopConnectionNotConnected, 26),
        measure (context, context.texts.pageHomeBodyTopConnectionConnected, 26)
      ),
      math.max (
        (measure (context, context.texts.pageHomeBodyTopConnectionConnecting, 26) + (3 * dotWidth)),
        (measure (context, context.texts.pageHomeBodyTopConnectionAutoConnecting, 26) + (3 * dotWidth))
      )
    );

    final double parametersNatural = math.max (
      math.max (
        measure (context, context.texts.pageHomeBodyTopParametersIpAddress ('255.255.255.255'), 18),
        measure (context, context.texts.pageHomeBodyTopParametersTimerDays (99, 23, 59, 59), 18)
      ),
      measure (context, context.texts.pageHomeBodyTopParametersNoConnection, 18)
    );


    final double opacity = (isConnected || showNoConnection)
      ? 1
      : 0;


    return (

      LayoutBuilder (
        builder: (BuildContext context, BoxConstraints constraints) {
          final double available = (constraints.maxWidth - 32 - 8);
          final double scale = math.min(
            1.0,
            math.min (
              available / connectionNatural,
              available / parametersNatural
            )
          ).clamp(0.2, 1);
          return (
            Column (
              children: [
                SizedBox (
                  height: 28 * scale
                ),
                Connection (
                  scale: scale
                ),
                SizedBox (
                  height: 0,
                  child: OverflowBox (
                    alignment: Alignment.topCenter,
                    maxHeight: 50 * scale,
                    child: Padding (
                      padding: EdgeInsets.only (
                        top: 9 * scale
                      ),
                      child: AnimatedOpacity (
                        duration: const Duration (
                          milliseconds: 250
                        ),
                        curve: Curves.easeOut,
                        opacity: opacity,
                        child: Parameters (
                          scale: scale
                        )
                      )
                    )
                  )
                )
              ]
            )
          );
        }
      )

    );

  }

}