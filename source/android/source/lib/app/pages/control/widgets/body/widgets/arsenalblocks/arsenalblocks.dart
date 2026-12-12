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
                  type: ArsenalBlockAccent.exchange,
                  title: context.texts.pageControlBodyArsenalBlocksExchangeTitle,
                  stata_1_Name: context.texts.pageControlBodyArsenalBlocksExchangeStata_1_Name,
                  stata_1_Value: context.texts.pageControlBodyArsenalBlocksExchangeStata_1_Value,
                  stata_2_Name: context.texts.pageControlBodyArsenalBlocksExchangeStata_2_Name,
                  stata_2_Value: context.texts.pageControlBodyArsenalBlocksExchangeStata_2_Value,
                  onPress: onPressExchange
                )
              ),
              Expanded (
                child: ArsenalBlock (
                  type: ArsenalBlockAccent.decentralization,
                  title: context.texts.pageControlBodyArsenalBlocksDecentralizationTitle,
                  stata_1_Name: context.texts.pageControlBodyArsenalBlocksDecentralizationStata_1_Name,
                  stata_1_Value: context.texts.pageControlBodyArsenalBlocksDecentralizationStata_1_Value,
                  stata_2_Name: context.texts.pageControlBodyArsenalBlocksDecentralizationStata_2_Name,
                  stata_2_Value: context.texts.pageControlBodyArsenalBlocksDecentralizationStata_2_Value,
                  onPress: onPressDecentralization
                )
              )
            ]
          ),
          ArsenalBlock (
            type: ArsenalBlockAccent.spam,
            title: context.texts.pageControlBodyArsenalBlocksSpamTitle,
            stata_1_Name: context.texts.pageControlBodyArsenalBlocksSpamStata_1_Name,
            stata_1_Value: context.texts.pageControlBodyArsenalBlocksSpamStata_1_Value,
            stata_2_Name: context.texts.pageControlBodyArsenalBlocksSpamStata_2_Name,
            stata_2_Value: context.texts.pageControlBodyArsenalBlocksSpamStata_2_Value,
            graph: context.texts.pageControlBodyArsenalBlocksSpamGraph,
            onPress: onPressSpam
          )
        ]
      )

    );

  }

}