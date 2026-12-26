// Home page - Body - Main

import 'package:flutter/material.dart';
import 'widgets/connect/connect.dart';
import 'widgets/states/states.dart';
import 'widgets/status/status.dart';



class Main extends StatelessWidget {

  const Main ({
    super.key
  });


  @override Widget build (BuildContext context) {

    return (

      Expanded (
        child: LayoutBuilder (
          builder: (BuildContext context, BoxConstraints constraints) {
            return (
              SingleChildScrollView (
                child: ConstrainedBox (
                  constraints: BoxConstraints (
                    minHeight: constraints.maxHeight
                  ),
                  child: const Padding (
                    padding: EdgeInsets.only (
                      left: 16,
                      right: 16,
                      bottom: 7
                    ),
                    child: Column (
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Status (),
                        Connect (),
                        States ()
                      ]
                    )
                  )
                )
              )
            );
          }
        )
      )

    );

  }

}