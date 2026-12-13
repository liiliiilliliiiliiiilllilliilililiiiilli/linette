// Control page - Body - Connections blocks

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/modules/methods/methods.dart';
import 'package:linette/app/modules/texts/texts.dart';
import 'package:linette/app/pages/published/published.dart';
import 'package:linette/app/pages/saved/saved.dart';
import 'package:linette/app/widgets/connectionsblock/connectionsblock.dart';
import 'package:linette/app/widgets/connectionsblock/models/stataquality/stataquality.dart';



class ConnectionsBlocks extends HookConsumerWidget {

  const ConnectionsBlocks ({
    super.key
  });


  @override Widget build (BuildContext context, WidgetRef ref) {

    final ValueNotifier <bool> state = useState (true);


    onPressSaved () {

      context.methods.freeze (ref);

      context.methods.navigateTo (context, SavedPage.address);

    }


    onPressPublished () {

      context.methods.freeze (ref);

      context.methods.navigateTo (context, PublishedPage.address);

    }


    return (

      Column (
        spacing: 8,
        children: [
          ConnectionsBlock (
            title: context.texts.pageControlBodyConnectionsBlocksSavedTitle,
            stata_1_Name: context.texts.pageControlBodyConnectionsBlocksSavedStata_1_Name,
            stata_1_Value: context.texts.pageControlBodyConnectionsBlocksSavedStata_1_Value,
            stata_1_Quality: ConnectionsBlockStataQuality.good,
            stata_2_Name: context.texts.pageControlBodyConnectionsBlocksSavedStata_2_Name,
            stata_2_Value: context.texts.pageControlBodyConnectionsBlocksSavedStata_2_Value,
            stata_2_Quality: ConnectionsBlockStataQuality.good,
            value: context.texts.pageControlBodyConnectionsBlocksSavedValue,
            onPress: onPressSaved
          ),
          if (state.value) (
            ConnectionsBlock (
              title: context.texts.pageControlBodyConnectionsBlocksPublishedTitle,
              stata_1_Name: context.texts.pageControlBodyConnectionsBlocksPublishedStata_1_Name,
              stata_1_Value: context.texts.pageControlBodyConnectionsBlocksPublishedStata_1_Value,
              stata_1_Quality: ConnectionsBlockStataQuality.good,
              stata_2_Name: context.texts.pageControlBodyConnectionsBlocksPublishedStata_2_Name,
              stata_2_Value: context.texts.pageControlBodyConnectionsBlocksPublishedStata_2_Value,
              stata_2_Quality: ConnectionsBlockStataQuality.neutral,
              value: context.texts.pageControlBodyConnectionsBlocksPublishedValue,
              onPress: onPressPublished
            )
          )
        ]
      )

    );

  }

}