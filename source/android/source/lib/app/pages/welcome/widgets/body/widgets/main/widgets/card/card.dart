// Welcome page - Body - Main - Card

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';



class CardComponent extends HookWidget {

  final List <String> frames;
  final String caption;
  final bool isActive;


  const CardComponent ({
    super.key,
    required this.frames,
    required this.caption,
    this.isActive = true
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <int> frame = useState (0);


    useEffect (() {

      if (!isActive) {

        return null;

      }


      final Timer timer = Timer.periodic (const Duration (milliseconds: 150), (_) {

        frame.value = ((frame.value + 1) % frames.length);

      });


      return timer.cancel;

    }, [isActive, frames.length]);


    return (

      Column (
        children: [
          Expanded (
            child: RepaintBoundary (
              child: ValueListenableBuilder <int> (
                valueListenable: frame,
                builder: (BuildContext context, int value, Widget? child) {
                  return (
                    SvgPicture.asset (
                      frames [value],
                      width: 250,
                      height: 250,
                      colorFilter: ColorFilter.mode (
                        context.colors.carouselCardIcon,
                        BlendMode.srcIn
                      )
                    )
                  );
                }
              )
            )
          ),
          const SizedBox (
            height: 12
          ),
          Text (
            caption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle (
              fontFamily: context.fonts.archivo,
              fontWeight: FontWeight.w500,
              fontSize: 18,
              color: context.colors.carouselCardText
            )
          )
        ]
      )

    );

  }

}