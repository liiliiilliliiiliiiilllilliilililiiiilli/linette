// Arsenal block global widget

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'package:linette/app/modules/icons/icons.dart';
import 'package:linette/app/widgets/graph/graph.dart';
import 'package:linette/app/widgets/presser/presser.dart';
import 'package:linette/app/widgets/presseranimator/presseranimator.dart';
import 'models/stata/stata.dart';
import 'models/type/type.dart';



class ArsenalBlock extends HookWidget {

  final ArsenalBlockType type;
  final String title;
  final ArsenalBlockStata stataFirst;
  final ArsenalBlockStata stataSecond;
  final List <double>? graph;
  final void Function () onPress;


  const ArsenalBlock ({
    super.key,
    required this.type,
    required this.title,
    required this.stataFirst,
    required this.stataSecond,
    this.graph,
    required this.onPress
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> isPressed = useState (false);


    final Color colorBack;
    final Color colorBorder;
    final Color colorGraphLine;
    final Color colorGraphLineDrop;
    final Color colorGraphDotBack;
    final Color colorGraphDotBorderInside;
    final Color colorGraphDotBorderOutside;
    final Color colorIcon;


    switch (type) {

      case ArsenalBlockType.exchange:

        colorBack = context.colors.arsenalBlockExchangeBack;
        colorBorder = context.colors.arsenalBlockExchangeBorder;
        colorGraphLine = context.colors.arsenalBlockExchangeGraphLine;
        colorGraphLineDrop = context.colors.arsenalBlockExchangeGraphLineDrop;
        colorGraphDotBack = context.colors.arsenalBlockExchangeGraphDotBack;
        colorGraphDotBorderInside = context.colors.arsenalBlockExchangeGraphDotBorderInside;
        colorGraphDotBorderOutside = context.colors.arsenalBlockExchangeGraphDotBorderOutside;
        colorIcon = context.colors.arsenalBlockExchangeIcon;

        break;

      case ArsenalBlockType.decentralization:

        colorBack = context.colors.arsenalBlockDecentralizationBack;
        colorBorder = context.colors.arsenalBlockDecentralizationBorder;
        colorGraphLine = context.colors.arsenalBlockDecentralizationGraphLine;
        colorGraphLineDrop = context.colors.arsenalBlockDecentralizationGraphLineDrop;
        colorGraphDotBack = context.colors.arsenalBlockDecentralizationGraphDotBack;
        colorGraphDotBorderInside = context.colors.arsenalBlockDecentralizationGraphDotBorderInside;
        colorGraphDotBorderOutside = context.colors.arsenalBlockDecentralizationGraphDotBorderOutside;
        colorIcon = context.colors.arsenalBlockDecentralizationIcon;

        break;

      case ArsenalBlockType.spam:

        colorBack = context.colors.arsenalBlockSpamBack;
        colorBorder = context.colors.arsenalBlockSpamBorder;
        colorGraphLine = context.colors.arsenalBlockSpamGraphLine;
        colorGraphLineDrop = context.colors.arsenalBlockSpamGraphLineDrop;
        colorGraphDotBack = context.colors.arsenalBlockSpamGraphDotBack;
        colorGraphDotBorderInside = context.colors.arsenalBlockSpamGraphDotBorderInside;
        colorGraphDotBorderOutside = context.colors.arsenalBlockSpamGraphDotBorderOutside;
        colorIcon = context.colors.arsenalBlockSpamIcon;

        break;

    }


    const int graphPointLimit = 12;


    final List <double>? visibleGraph = (graph == null)
      ? null
      : (graph!.length > graphPointLimit)
        ? graph!.sublist (graph!.length - graphPointLimit)
        : graph;


    return (

      Presser (
        onPress: onPress,
        isPressed: isPressed,
        child: PresserAnimator (
          isPressed: isPressed,
          scaleRate: 0.985,
          child: Container (
            decoration: BoxDecoration (
              border: Border.all (
                width: 2,
                color: colorBorder
              ),
              borderRadius: BorderRadius.circular (16),
              color: colorBack
            ),
            padding: const EdgeInsets.symmetric (
              horizontal: 16,
              vertical: 12
            ),
            child: IntrinsicHeight (
              child: Row (
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 16,
                children: [
                  Flexible (
                    child: Column (
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 8,
                      children: [
                        Text (
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle (
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            height: 1,
                            color: context.colors.arsenalBlockTitle
                          )
                        ),
                        Row (
                          mainAxisSize: MainAxisSize.min,
                          spacing: 4,
                          children: [
                            Flexible (
                              child: Text (
                                stataFirst.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle (
                                  fontWeight: FontWeight.w400,
                                  fontSize: 13,
                                  height: 1,
                                  color: context.colors.arsenalBlockStata
                                )
                              )
                            ),
                            Text (
                              stataFirst.value,
                              style: TextStyle (
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                                height: 1,
                                color: context.colors.arsenalBlockStata
                              )
                            )
                          ]
                        ),
                        Row (
                          mainAxisSize: MainAxisSize.min,
                          spacing: 4,
                          children: [
                            Flexible (
                              child: Text (
                                stataSecond.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle (
                                  fontWeight: FontWeight.w400,
                                  fontSize: 13,
                                  height: 1,
                                  color: context.colors.arsenalBlockStata
                                )
                              )
                            ),
                            Text (
                              stataSecond.value,
                              style: TextStyle (
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                                height: 1,
                                color: context.colors.arsenalBlockStata
                              )
                            )
                          ]
                        )
                      ]
                    )
                  ),
                  if (visibleGraph case final visibleGraph?) (
                    Expanded (
                      child: Padding (
                        padding: const EdgeInsets.symmetric (
                          vertical: 5
                        ),
                        child: Graph (
                          visibleGraph,
                          colorLine: colorGraphLine,
                          colorLineDrop: colorGraphLineDrop,
                          colorDotBack: colorGraphDotBack,
                          colorDotBorderInside: colorGraphDotBorderInside,
                          colorDotBorderOutside: colorGraphDotBorderOutside
                        )
                      )
                    )
                  ),
                  Center (
                    child: SvgPicture.asset (
                      context.icons.buttonGo,
                      width: 12.5,
                      height: 12.5,
                      colorFilter: ColorFilter.mode (
                        colorIcon,
                        BlendMode.srcIn
                      )
                    )
                  )
                ]
              )
            )
          )
        )
      )

    );

  }

}