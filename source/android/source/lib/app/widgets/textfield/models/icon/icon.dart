// Text field global widget - Icon model

import 'package:flutter/widgets.dart';



class TextFieldIcon {

  final String asset;
  final bool isActive;
  final double size;
  final Offset offset;
  final double angle;
  final void Function ()? onPress;


  const TextFieldIcon (
    this.asset, {
    this.isActive = false,
    this.size = 19,
    this.offset = const Offset (0, 0),
    this.angle = 0,
    this.onPress
  });

}