// Control page - Body - Connections blocks

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'widgets/block/block.dart';



class ConnectionsBlocks extends HookWidget {

  const ConnectionsBlocks ({
    super.key
  });


  @override Widget build (BuildContext context) {

    final ValueNotifier <bool> state = useState (false);


    return (

      Column (
        spacing: 8,
        children: [
          Block (
            title: context.texts.pageControlBodyConnectionsBlocksSavedTitle,
            stata_1_Name: context.texts.pageControlBodyConnectionsBlocksSavedStata_1_Name,
            stata_1_Value: context.texts.pageControlBodyConnectionsBlocksSavedStata_1_Value,
            stata_2_Name: context.texts.pageControlBodyConnectionsBlocksSavedStata_2_Name,
            stata_2_Value: context.texts.pageControlBodyConnectionsBlocksSavedStata_2_Value,
            value: context.texts.pageControlBodyConnectionsBlocksSavedValue
          ),
          if (state.value) (
            Block (
              title: context.texts.pageControlBodyConnectionsBlocksPublishedTitle,
              stata_1_Name: context.texts.pageControlBodyConnectionsBlocksPublishedStata_1_Name,
              stata_1_Value: context.texts.pageControlBodyConnectionsBlocksPublishedStata_1_Value,
              stata_2_Name: context.texts.pageControlBodyConnectionsBlocksPublishedStata_2_Name,
              stata_2_Value: context.texts.pageControlBodyConnectionsBlocksPublishedStata_2_Value,
              value: context.texts.pageControlBodyConnectionsBlocksPublishedValue
            )
          )
        ]
      )

    );

  }

}