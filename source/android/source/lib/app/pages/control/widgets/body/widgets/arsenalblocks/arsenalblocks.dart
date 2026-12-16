// Control page - Body - Arsenal blocks

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/pages/decentralization/decentralization.dart';
import 'package:linette/app/pages/exchange/exchange.dart';
import 'package:linette/app/pages/spam/spam.dart';
import 'package:linette/app/widgets/arsenalblock/arsenalblock.dart';
import 'package:linette/app/widgets/arsenalblock/models/accent/accent.dart';
import 'package:linette/app/widgets/arsenalblock/models/stata/stata.dart';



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


    return (

      Column (
        spacing: 8,
        children: [
          Row (
            spacing: 8,
            children: [
              Expanded (
                child: ArsenalBlock (
                  accent: ArsenalBlockAccent.exchange,
                  title: context.texts.pageControlBodyArsenalBlocksExchangeTitle,
                  stataFirst: ArsenalBlockStata (
                    name: context.texts.pageControlBodyArsenalBlocksExchangeStata_1_Name,
                    value: context.texts.pageControlBodyArsenalBlocksExchangeStata_1_Value
                  ),
                  stataSecond: ArsenalBlockStata (
                    name: context.texts.pageControlBodyArsenalBlocksExchangeStata_2_Name,
                    value: context.texts.pageControlBodyArsenalBlocksExchangeStata_2_Value
                  ),
                  onPress: onPressExchange
                )
              ),
              Expanded (
                child: ArsenalBlock (
                  accent: ArsenalBlockAccent.decentralization,
                  title: context.texts.pageControlBodyArsenalBlocksDecentralizationTitle,
                  stataFirst: ArsenalBlockStata (
                    name: context.texts.pageControlBodyArsenalBlocksDecentralizationStata_1_Name,
                    value: context.texts.pageControlBodyArsenalBlocksDecentralizationStata_1_Value
                  ),
                  stataSecond: ArsenalBlockStata (
                    name: context.texts.pageControlBodyArsenalBlocksDecentralizationStata_2_Name,
                    value: context.texts.pageControlBodyArsenalBlocksDecentralizationStata_2_Value
                  ),
                  onPress: onPressDecentralization
                )
              )
            ]
          ),
          ArsenalBlock (
            accent: ArsenalBlockAccent.spam,
            title: context.texts.pageControlBodyArsenalBlocksSpamTitle,
            stataFirst: ArsenalBlockStata (
              name: context.texts.pageControlBodyArsenalBlocksSpamStata_1_Name,
              value: context.texts.pageControlBodyArsenalBlocksSpamStata_1_Value
            ),
            stataSecond: ArsenalBlockStata (
              name: context.texts.pageControlBodyArsenalBlocksSpamStata_2_Name,
              value: context.texts.pageControlBodyArsenalBlocksSpamStata_2_Value
            ),
            graph: const [1.8, 2.4, 3.2, 4.1, 3.7, 4.5, 3.9, 3.2, 3.6, 2.9],
            onPress: onPressSpam
          )
        ]
      )

    );

  }

}