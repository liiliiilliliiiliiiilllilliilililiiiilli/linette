// Wallet window - Table

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/colors/colors.dart';
import 'widgets/separator/separator.dart';
import 'widgets/separator/models/type/type.dart';
import 'widgets/stata/stata.dart';



class TableComponent extends HookWidget {

  final TableStata topLeft;
  final TableStata topRight;
  final Widget bottom;


  const TableComponent ({
    super.key,
    required this.topLeft,
    required this.topRight,
    required this.bottom
  });


  @override Widget build (BuildContext context) {

    final GlobalKey topKey = useMemoized (GlobalKey.new);

    final ValueNotifier <double> topHeight = useState (60);


    useEffect (() {

      WidgetsBinding.instance.addPostFrameCallback ((_) {

        final RenderObject? renderObject = topKey.currentContext?.findRenderObject ();


        if ((renderObject is RenderBox) && renderObject.hasSize) {

          final double height = renderObject.size.height;


          if (height != topHeight.value) {

            topHeight.value = height;

          }

        }

      });


      return null;

    });


    return (

      Container (
        padding: const EdgeInsets.all (16),
        decoration: BoxDecoration (
          border: Border.all (
            width: 2,
            color: context.colors.windowBodyTableBorder,
          ),
          borderRadius: BorderRadius.circular (24)
        ),
        child: Column (
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 16,
          children: [
            IntrinsicHeight (
              key: topKey,
              child: Row (
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded (
                    child: topLeft
                  ),
                  const Padding (
                    padding: EdgeInsets.symmetric (
                      horizontal: 12
                    ),
                    child: Separator (
                      type: SeparatorType.vertical
                    )
                  ),
                  Expanded (
                    child: topRight
                  )
                ]
              )
            ),
            const Separator (
              type: SeparatorType.horizontal
            ),
            SizedBox (
              height: topHeight.value,
              child: bottom
            )
          ]
        )
      )

    );

  }

}