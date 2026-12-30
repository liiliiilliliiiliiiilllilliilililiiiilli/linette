// Window global widget - Top

import 'package:flutter/material.dart';
import 'package:linette/app/modules/colors/colors.dart';



class TopComponent extends StatelessWidget {

  final String title;


  const TopComponent (
    this.title, {
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      Container (
        padding: const EdgeInsets.only (
          top: 14,
          left: 20,
          right: 20,
          bottom: 14 - 2
        ),
        decoration: BoxDecoration (
          border: Border (
            bottom: BorderSide (
              width: 2,
              color: context.colors.windowTopBorderBottom
            )
          ),
          color: context.colors.windowTopBack
        ),
        child: Text (
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle (
            fontWeight: FontWeight.w600,
            fontSize: 15.5,
            color: context.colors.windowTopText
          )
        )
      )

    );

  }

}