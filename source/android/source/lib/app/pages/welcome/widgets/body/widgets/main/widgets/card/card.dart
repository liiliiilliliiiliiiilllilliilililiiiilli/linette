// Welcome page - Body - Main - Card

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/fonts/fonts.dart';
import 'package:linette/app/hooks/periodictick/periodictick.dart';



class CardComponent extends HookWidget {

  final List <String> frames;
  final String caption;


  const CardComponent ({
    super.key,
    required this.frames,
    required this.caption
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <int> frame = useState (0);


    usePeriodicTick (const Duration (milliseconds: 150), () {

      frame.value = ((frame.value + 1) % frames.length);

    });


    return (

      Column (
        children: [
          Expanded (
            child: SvgPicture.asset (
              frames [frame.value],
              width: 250,
              height: 250,
              colorFilter: ColorFilter.mode (
                context.colors.carouselCardIcon,
                BlendMode.srcIn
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