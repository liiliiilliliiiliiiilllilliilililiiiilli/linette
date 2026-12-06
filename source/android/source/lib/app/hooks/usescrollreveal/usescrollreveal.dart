// Use scroll fab reveal

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';



AnimationController useScrollReveal (ScrollController scrollController, {double threshold = 4, Duration duration = const Duration (milliseconds: 200), Duration reverseDuration = const Duration (milliseconds: 200)}) {

  final TickerProvider vsync = useSingleTickerProvider ();


  final AnimationController controller = useMemoized (() {

    return (

      AnimationController (
        vsync: vsync,
        duration: duration,
        reverseDuration: reverseDuration,
        value: 1
      )

    );

  }, [vsync]);


  useEffect (() {

    return () => controller.dispose ();

  }, [controller]);


  final ObjectRef <double> lastOffset = useRef (0);


  useEffect (() {

    void onScroll () {

      if (!scrollController.hasClients) {

        return;

      }


      final double offset = scrollController.offset;
      final double delta = offset - lastOffset.value;


      lastOffset.value = offset;


      if (offset <= scrollController.position.minScrollExtent) {

        if (!controller.isCompleted) {

          controller.forward ();

        }


        return;

      }


      if (delta > threshold) {

        if (!controller.isDismissed) {

          controller.reverse ();

        }

      }

      else if (delta < -threshold) {

        if (!controller.isCompleted) {

          controller.forward ();

        }

      }

    }


    scrollController.addListener (onScroll);


    return () {

      scrollController.removeListener (onScroll);

    };

  }, [scrollController, controller, threshold]);


  return controller;

}