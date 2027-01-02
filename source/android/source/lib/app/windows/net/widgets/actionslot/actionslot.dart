// Net window - Action slot

import 'package:flutter/material.dart';



class ActionSlot extends StatelessWidget {

  final bool isVisible;
  final Widget child;


  const ActionSlot ({
    super.key,
    required this.isVisible,
    required this.child
  });


  @override Widget build (BuildContext context) {

    const Duration duration = Duration (milliseconds: 200);


    return (

      IgnorePointer (
        ignoring: !isVisible,
        child: AnimatedSize (
          duration: duration,
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: AnimatedSwitcher (
            duration: duration,
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            layoutBuilder: (Widget? currentChild, List <Widget> previousChildren) {
              return (
                Stack (
                  alignment: Alignment.topCenter,
                  children: [
                    ...previousChildren,
                    if (currentChild != null) (
                      currentChild
                    )
                  ]
                )
              );
            },
            child: (isVisible) ? (
              Padding (
                key: const ValueKey (true),
                padding: const EdgeInsets.only (
                  top: 8 * 2
                ),
                child: child
              )
            ) : (
              const SizedBox (
                key: ValueKey (false),
                width: double.infinity,
                height: 0
              )
            )
          )
        )
      )

    );

  }

}