// Home page - Body - Background

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/connection/connection.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'widgets/noise/noise.dart';
import 'widgets/water/water.dart';
import 'widgets/waves/waves.dart';



class Background extends HookConsumerWidget {

  final Duration duration;


  const Background ({
    super.key,
    this.duration = const Duration (milliseconds: 700)
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ConnectionStatus status = ref.watch (connectionProvider);

    final GlobalKey anchorKey = ref.read (connectionAnchorKeyProvider);


    final GlobalKey surfaceKey = useMemoized (() => GlobalKey (debugLabel: 'backgroundSurface'));


    const double topDarkness = 0.8;
    const double topDarknessHeight = 0.375;


    return (

      ClipRect (
        key: surfaceKey,
        child: ColoredBox (
          color: context.colors.noiseBack,
          child: Stack (
            fit: StackFit.expand,
            children: [
              _Layer (
                isActive: status == ConnectionStatus.disconnected,
                duration: duration,
                child: Noise (
                  scale: 0.03 * 0.75,
                  speed: 0.2 * 8 * 0.33,
                  sharpness: 2,
                  blurSigma: 32,
                  resolution: 50,
                  primaryColor: context.colors.noisePrimary,
                  secondaryColor: context.colors.noiseSecondary,
                  backgroundColor: context.colors.noiseBack
                )
              ),
              _Layer (
                isActive: (status == ConnectionStatus.connecting) || (status == ConnectionStatus.autoConnecting),
                duration: duration,
                child: Waves (
                  color: context.colors.noisePrimary,
                  anchorKey: anchorKey,
                  surfaceKey: surfaceKey
                )
              ),
              _Layer (
                isActive: status == ConnectionStatus.connected,
                duration: duration,
                child: Water (
                  scale: 0.08,
                  speed: 2.5,
                  sharpness: 1.6,
                  blurSigma: 32,
                  resolution: 25,
                  primaryColor: context.colors.noisePrimary,
                  secondaryColor: context.colors.noiseSecondary,
                  backgroundColor: context.colors.noiseBack
                )
              ),
              if (topDarkness > 0) (  // Верхнее затемнение у эффектов
                Positioned.fill (
                  child: IgnorePointer (
                    child: Container (
                      decoration: BoxDecoration (
                        gradient: LinearGradient (
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: const [
                            0,
                            topDarknessHeight * 0.5,
                            topDarknessHeight
                          ],
                          colors: [
                            context.colors.noiseBack.withValues (
                              alpha: topDarkness
                            ),
                            context.colors.noiseBack.withValues (
                              alpha: topDarkness * 0.6
                            ),
                            context.colors.noiseBack.withValues (
                              alpha: 0
                            )
                          ]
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

    );

  }

}



class _Layer extends HookWidget {

  final bool isActive;
  final Duration duration;
  final Widget child;


  const _Layer ({
    required this.isActive,
    required this.duration,
    required this.child
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> isTicking = useState (isActive);


    useEffect (() {

      if (isActive) {

        isTicking.value = true;

      }


      return null;

    }, [isActive]);


    final double opacity = isActive
      ? 1
      : 0;


    return (

      TickerMode (
        enabled: isTicking.value,
        child: AnimatedOpacity (
          duration: duration,
          curve: Curves.easeInOut,
          opacity: opacity,
          onEnd: () {
            if (!isActive) {
              isTicking.value = false;
            }
          },
          child: child
        )
      )

    );

  }

}