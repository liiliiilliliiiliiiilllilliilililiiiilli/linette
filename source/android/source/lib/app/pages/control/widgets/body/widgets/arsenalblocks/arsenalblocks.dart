// Control page - Body - Arsenal blocks

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/pages/decentralization/decentralization.dart';
import 'package:linette/app/pages/exchange/exchange.dart';
import 'package:linette/app/pages/spam/spam.dart';
import 'package:linette/app/widgets/arsenalblock/arsenalblock.dart';
import 'package:linette/app/widgets/arsenalblock/models/stata/stata.dart';
import 'package:linette/app/widgets/arsenalblock/models/type/type.dart';



class ArsenalBlocks extends ConsumerWidget {

  const ArsenalBlocks ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    onPressExchange () {

      context.methods.freeze (ref);

      context.methods.navigateTo (context, ExchangePage.address);

    }


    onPressDecentralization () {

      context.methods.freeze (ref);

      context.methods.navigateTo (context, DecentralizationPage.address);

    }


    onPressSpam () {

      context.methods.freeze (ref);

      context.methods.navigateTo (context, SpamPage.address);

    }


    const double stackThreshold = 340;


    const List <double> exchangeGraph = [2.7, 2.9, 2.6, 2.8, 3, 2.7, 2.9, 2.8, 2.6, 2.9];

    const List <double> decentralizationGraph = [2, 3.6, 1.5, 3.9, 1.8, 4.2, 2.1, 3.7, 1.6, 4];

    const List <double> spamGraph = [1.8, 2.4, 3.2, 4.1, 3.7, 4.5, 3.9, 3.2, 3.6, 2.9];


    return (

      LayoutBuilder (
        builder: (BuildContext context, BoxConstraints constraints) {

          final bool stack = (constraints.maxWidth < stackThreshold);


          final Widget exchange = ArsenalBlock (
            type: ArsenalBlockType.exchange,
            title: context.texts.pageControlBodyArsenalBlocksExchangeTitle,
            stataFirst: ArsenalBlockStata (
              name: context.texts.pageControlBodyArsenalBlocksExchangeStata_1_Name,
              value: context.texts.pageControlBodyArsenalBlocksExchangeStata_1_Value
            ),
            stataSecond: ArsenalBlockStata (
              name: context.texts.pageControlBodyArsenalBlocksExchangeStata_2_Name,
              value: context.texts.pageControlBodyArsenalBlocksExchangeStata_2_Value
            ),
            graph: stack
              ? exchangeGraph
              : null,
            onPress: onPressExchange
          );


          final Widget decentralization = ArsenalBlock (
            type: ArsenalBlockType.decentralization,
            title: context.texts.pageControlBodyArsenalBlocksDecentralizationTitle,
            stataFirst: ArsenalBlockStata (
              name: context.texts.pageControlBodyArsenalBlocksDecentralizationStata_1_Name,
              value: context.texts.pageControlBodyArsenalBlocksDecentralizationStata_1_Value
            ),
            stataSecond: ArsenalBlockStata (
              name: context.texts.pageControlBodyArsenalBlocksDecentralizationStata_2_Name,
              value: context.texts.pageControlBodyArsenalBlocksDecentralizationStata_2_Value
            ),
            graph: stack
              ? decentralizationGraph
              : null,
            onPress: onPressDecentralization
          );


          final Widget spam = ArsenalBlock (
            type: ArsenalBlockType.spam,
            title: context.texts.pageControlBodyArsenalBlocksSpamTitle,
            stataFirst: ArsenalBlockStata (
              name: context.texts.pageControlBodyArsenalBlocksSpamStata_1_Name,
              value: context.texts.pageControlBodyArsenalBlocksSpamStata_1_Value
            ),
            stataSecond: ArsenalBlockStata (
              name: context.texts.pageControlBodyArsenalBlocksSpamStata_2_Name,
              value: context.texts.pageControlBodyArsenalBlocksSpamStata_2_Value
            ),
            graph: spamGraph,
            onPress: onPressSpam
          );


          return (

            Column (
              spacing: 8,
              children: [
                if (stack) ... [
                  exchange,
                  decentralization
                ]
                else (
                  Row (
                    spacing: 8,
                    children: [
                      Expanded (
                        child: exchange
                      ),
                      Expanded (
                        child: decentralization
                      )
                    ]
                  )
                ),
                spam
              ]
            )

          );

        }
      )

    );

  }

}