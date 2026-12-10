// Use scroll fab hook

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';



enum ScrollFabMode {
  hidden,
  toTop,
  toSaved
}



class ScrollFab {

  final ScrollFabMode mode;
  final void Function () onPress;
  final bool Function (ScrollNotification) onNotification;


  const ScrollFab ({
    required this.mode,
    required this.onPress,
    required this.onNotification
  });

}



ScrollFab useScrollFab (ScrollController scrollController, {double threshold = 120, Duration duration = const Duration (milliseconds: 300), Duration offerDuration = const Duration (milliseconds: 3000)}) {

  final BuildContext context = useContext ();

  final ValueNotifier <ScrollFabMode> mode = useState (ScrollFabMode.hidden);

  final ObjectRef <double?> savedOffset = useRef (null);


  // Пока едем сами, уведомления скролла не должны менять состояние:

  final ObjectRef <bool> isProgrammatic = useRef (false);


  void sync () {

    if (!scrollController.hasClients) {

      mode.value = ScrollFabMode.hidden;


      return;

    }


    mode.value = (scrollController.offset > threshold)
      ? ScrollFabMode.toTop
      : (savedOffset.value != null)
        ? ScrollFabMode.toSaved
        : ScrollFabMode.hidden;

  }


  bool onNotification (ScrollNotification notification) {

    if (notification.metrics.axis != Axis.vertical) {

      return false;

    }


    // Предложение вернуться отменяется, если пользователь взялся за список сам:

    if ((notification is ScrollStartNotification) && (notification.dragDetails != null)) {

      isProgrammatic.value = false;

      savedOffset.value = null;

    }


    if (!isProgrammatic.value) {

      sync ();

    }


    return false;

  }


  Future <void> onPress () async {

    if ((!scrollController.hasClients) || (mode.value == ScrollFabMode.hidden)) {

      return;

    }


    final double target;


    if (mode.value == ScrollFabMode.toTop) {

      savedOffset.value = scrollController.offset;

      target = 0;

    }

    else {

      // Не уезжаем за пределы, если список мог стать короче:

      target = (savedOffset.value ?? 0).clamp(0, scrollController.position.maxScrollExtent);

      savedOffset.value = null;

    }


    isProgrammatic.value = true;


    await scrollController.animateTo (
      target,
      duration: duration,
      curve: Curves.easeOutCubic
    );


    isProgrammatic.value = false;


    if (!context.mounted) {

      return;

    }


    sync ();

  }


  useEffect (() {

    if (mode.value != ScrollFabMode.toSaved) {

      return null;

    }


    final Timer timer = Timer (offerDuration, () {

      if (isProgrammatic.value) {

        return;

      }


      savedOffset.value = null;


      sync ();

    });


    return () => timer.cancel ();

  }, [mode.value]);


  return (

    ScrollFab (
      mode: mode.value,
      onPress: onPress,
      onNotification: onNotification
    )

  );

}