// Use scroll fab hook

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';



enum ScrollFabMode {
  hidden,
  toTop,
  toSaved
}



class UseScrollFabResult {

  final ScrollFabMode mode;
  final void Function () onPress;
  final bool Function (ScrollNotification) onNotification;


  const UseScrollFabResult ({
    required this.mode,
    required this.onPress,
    required this.onNotification
  });

}



UseScrollFabResult useScrollFab (ScrollController controller, {double threshold = 120, Duration duration = const Duration (milliseconds: 300)}) {

  final BuildContext context = useContext ();

  final ValueNotifier <ScrollFabMode> mode = useState (ScrollFabMode.hidden);

  final ObjectRef <double?> savedOffset = useRef (null);


  // Пока едем сами, уведомления скролла не должны менять состояние:

  final ObjectRef <bool> isProgrammatic = useRef (false);


  void sync () {

    if (!controller.hasClients) {

      mode.value = ScrollFabMode.hidden;


      return;

    }


    mode.value = (controller.offset > threshold)
      ? ScrollFabMode.toTop
      : (
          (savedOffset.value != null)
            ? ScrollFabMode.toSaved
            : ScrollFabMode.hidden
        );

  }


  bool onNotification (ScrollNotification notification) {

    if (notification.metrics.axis != Axis.vertical) {

      return false;

    }


    // Пользователь взялся за список сам - предложение вернуться отменяется:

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

    if ((!controller.hasClients) || (mode.value == ScrollFabMode.hidden)) {

      return;

    }


    final double target;


    if (mode.value == ScrollFabMode.toTop) {

      savedOffset.value = controller.offset;

      target = 0;

    }

    else {

      // Список мог стать короче - не уезжаем за пределы:

      target = (savedOffset.value ?? 0).clamp(0.0, controller.position.maxScrollExtent);
      savedOffset.value = null;

    }


    isProgrammatic.value = true;


    await controller.animateTo (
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


  return UseScrollFabResult (
    mode: mode.value,
    onPress: onPress,
    onNotification: onNotification
  );

}