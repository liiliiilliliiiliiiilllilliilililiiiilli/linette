// Control page - Body - Arsenal blocks

import 'package:flutter/material.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'widgets/block/block.dart';
import 'models/accent/accent.dart';



class ArsenalBlocks extends StatelessWidget {

  const ArsenalBlocks ({
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      Column (
        spacing: 8,
        children: [
          Row (
            spacing: 8,
            children: [
              Expanded (
                child: Block (
                  type: ArsenalBlockAccent.exchange,
                  title: context.texts.pageControlBodyArsenalBlocksExchangeTitle,
                  stata_1_Name: context.texts.pageControlBodyArsenalBlocksExchangeStata_1_Name,
                  stata_1_Value: context.texts.pageControlBodyArsenalBlocksExchangeStata_1_Value,
                  stata_2_Name: context.texts.pageControlBodyArsenalBlocksExchangeStata_2_Name,
                  stata_2_Value: context.texts.pageControlBodyArsenalBlocksExchangeStata_2_Value
                )
              ),
              Expanded (
                child: Block (
                  type: ArsenalBlockAccent.decentralization,
                  title: context.texts.pageControlBodyArsenalBlocksDecentralizationTitle,
                  stata_1_Name: context.texts.pageControlBodyArsenalBlocksDecentralizationStata_1_Name,
                  stata_1_Value: context.texts.pageControlBodyArsenalBlocksDecentralizationStata_1_Value,
                  stata_2_Name: context.texts.pageControlBodyArsenalBlocksDecentralizationStata_2_Name,
                  stata_2_Value: context.texts.pageControlBodyArsenalBlocksDecentralizationStata_2_Value
                )
              )
            ]
          ),
          Block (
            type: ArsenalBlockAccent.spam,
            title: context.texts.pageControlBodyArsenalBlocksSpamTitle,
            stata_1_Name: context.texts.pageControlBodyArsenalBlocksSpamStata_1_Name,
            stata_1_Value: context.texts.pageControlBodyArsenalBlocksSpamStata_1_Value,
            stata_2_Name: context.texts.pageControlBodyArsenalBlocksSpamStata_2_Name,
            stata_2_Value: context.texts.pageControlBodyArsenalBlocksSpamStata_2_Value,
            graph: context.texts.pageControlBodyArsenalBlocksSpamGraph
          )
        ]
      )

    );

  }

}