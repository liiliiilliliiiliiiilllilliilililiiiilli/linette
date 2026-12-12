// Liner text field global widget - Scope

import 'package:flutter/material.dart';



class Scope extends InheritedWidget {

  final void Function () onMenuOpen;
  final void Function () onMenuClose;


  const Scope ({
    super.key,
    required this.onMenuOpen,
    required this.onMenuClose,
    required super.child
  });


  static Scope? maybeOf (BuildContext context) {

    return context.getInheritedWidgetOfExactType <Scope> ();

  }


  @override bool updateShouldNotify (covariant Scope oldWidget) {

    return (

      (onMenuOpen != oldWidget.onMenuOpen) ||
      (onMenuClose != oldWidget.onMenuClose)

    );

  }

}