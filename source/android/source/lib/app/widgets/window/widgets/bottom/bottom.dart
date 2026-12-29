// Window global widget - Bottom

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';
import 'models/action/action.dart';



class BottomComponent extends HookConsumerWidget {

  final ActionModel? actionLeft;
  final ActionModel actionRight;
  final ValueNotifier <bool>? activity;


  const BottomComponent ({
    super.key,
    this.actionLeft,
    required this.actionRight,
    this.activity
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ValueNotifier <bool> isPressed_1 = useState (false);
    final ValueNotifier <bool> isPressed_2 = useState (false);


    void onPressLeft () {

      context.methods.freeze (ref);

      actionLeft?.onPress ();

    }


    void onPressRight () {

      context.methods.freeze (ref);

      actionRight.onPress ();

    }


    final Color? actionLeftColor = (actionLeft != null)

      ? switch (actionLeft!.type) {

        ActionTypeModel.regular => context.colors.windowBottomTextRegular,
        ActionTypeModel.secondary => context.colors.windowBottomTextSecondary,
        ActionTypeModel.important => context.colors.windowBottomTextImportant,
        ActionTypeModel.disabled => context.colors.windowBottomTextDisabled,

      }

      : null;


    final Color actionRightColor = switch (actionRight.type) {

      ActionTypeModel.regular => context.colors.windowBottomTextRegular,
      ActionTypeModel.secondary => context.colors.windowBottomTextSecondary,
      ActionTypeModel.important => context.colors.windowBottomTextImportant,
      ActionTypeModel.disabled => context.colors.windowBottomTextDisabled

    };


    return (

      (actionLeft != null) ? (
        Row (
          spacing: 8,
          children: [
            Expanded (
              child: IgnorePointer (
                ignoring: actionLeft!.isDisabled,
                child: Presser (
                  onPress: onPressLeft,
                  isPressed: isPressed_1,
                  child: PresserAnimator (
                    isPressed: isPressed_1,
                    scaleRate: 0.96,
                    child: Container (
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.only (
                        top: 14,
                        left: 36,
                        bottom: 14
                      ),
                      child: Text (
                        actionLeft!.text,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle (
                          fontWeight: FontWeight.w400,
                          fontSize: 15.5,
                          height: 1.2,
                          color: actionLeftColor
                        )
                      )
                    )
                  )
                )
              )
            ),
            Expanded (
              child: IgnorePointer (
                ignoring: actionRight.isDisabled,
                child: Presser (
                  onPress: onPressRight,
                  isPressed: isPressed_2,
                  child: PresserAnimator (
                    isPressed: isPressed_2,
                    scaleRate: 0.96,
                    child: Container (
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only (
                        top: 14,
                        right: 36,
                        bottom: 14
                      ),
                      child: Text (
                        actionRight.text,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle (
                          fontWeight: FontWeight.w400,
                          fontSize: 15.5,
                          height: 1.2,
                          color: actionRightColor
                        )
                      )
                    )
                  )
                )
              )
            )
          ]
        )
      ) : (
        IgnorePointer (
          ignoring: actionRight.isDisabled,
          child: Presser (
            onPress: onPressRight,
            isPressed: isPressed_2,
            child: PresserAnimator (
              isPressed: isPressed_2,
              scaleRate: 0.98,
              child: Container (
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only (
                  top: 14,
                  right: 36,
                  bottom: 14
                ),
                child: Text (
                  actionRight.text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle (
                    fontWeight: FontWeight.w400,
                    fontSize: 15.5,
                    height: 1.2,
                    color: actionRightColor
                  )
                )
              )
            )
          )
        )
      )

    );

  }

}