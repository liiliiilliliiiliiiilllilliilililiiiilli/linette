// Use connections groups choose hook

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';



class ConnectionsGroupIndex extends InheritedWidget {

  final int groupIndex;


  const ConnectionsGroupIndex ({
    super.key,
    required this.groupIndex,
    required super.child
  });


  static int of (BuildContext context) => context.dependOnInheritedWidgetOfExactType<ConnectionsGroupIndex>()!.groupIndex;


  @override bool updateShouldNotify (covariant ConnectionsGroupIndex oldWidget) => (oldWidget.groupIndex != groupIndex);

}



class ConnectionsGroupsChoose extends ChangeNotifier {

  final bool isEnabled;


  ConnectionsGroupsChoose ({
    this.isEnabled = true
  });


  int totalCount = 0;  // Всего соединений во всех группах

  int get deletionCount => _isChoosing  // Сколько пойдет под удаление
    ? _chosen.length
    : totalCount;


  bool _isChoosing = false;

  final Set <(int, int)> _chosen = {};


  bool get isChoosing => _isChoosing;

  int get count => _chosen.length;


  bool isConnectionChosen ({required int group, required int connection}) {

    return _chosen.contains ((group, connection));

  }


  bool isUserFullyChosen (int group, int connectionCount) {

    if (connectionCount == 0) {

      return false;

    }

    for (int i = 0; i < connectionCount; i++) {

      if (!_chosen.contains ((group, i))) {

        return false;

      }

    }


    return true;

  }


  void toggleChoosing () {

    if (!isEnabled) {

      return;

    }


    _isChoosing = !_isChoosing;


    if (!_isChoosing) {

      _chosen.clear ();

    }


    notifyListeners ();

  }


  void toggleConnection (int group, int connection) {

    if (!isEnabled || !_isChoosing) {

      return;

    }


    final (int, int) key = (group, connection);


    if (_chosen.contains (key)) {

      _chosen.remove (key);

    }

    else {

      _chosen.add (key);

    }


    notifyListeners ();

  }


  void toggleUser (int group, int connectionCount) {

    if (!isEnabled || !_isChoosing) {

      return;

    }


    if (isUserFullyChosen (group, connectionCount)) {

      for (int i = 0; i < connectionCount; i++) {

        _chosen.remove ((group, i));

      }

    }

    else {

      for (int i = 0; i < connectionCount; i++) {

        _chosen.add ((group, i));

      }

    }

    notifyListeners ();

  }


  void finish () {

    _isChoosing = false;

    _chosen.clear ();


    notifyListeners ();

  }

}



ConnectionsGroupsChoose useConnectionsGroupsChoose (int totalCount, {bool isEnabled = true}) {

  final ConnectionsGroupsChoose controller = useMemoized (() {

    return (

      ConnectionsGroupsChoose (
        isEnabled: isEnabled
      )

    );

  }, [isEnabled]);


  useEffect (() {

    return () => controller.dispose ();

  }, [controller]);


  controller.totalCount = totalCount;


  useListenable (controller);


  return controller;

}



class ConnectionsGroupsChooseScope extends InheritedWidget {

  final ConnectionsGroupsChoose choose;


  const ConnectionsGroupsChooseScope ({
    super.key,
    required this.choose,
    required super.child
  });


  static ConnectionsGroupsChoose of (BuildContext context) {

    final ConnectionsGroupsChooseScope? scope = context.dependOnInheritedWidgetOfExactType <ConnectionsGroupsChooseScope> ();

    assert (scope != null, 'ConnectionsGroupsChooseScope not found');


    return scope!.choose;

  }


  @override bool updateShouldNotify (covariant ConnectionsGroupsChooseScope oldWidget) {

    return (oldWidget.choose != choose);

  }

}



class ConnectionsGroupsChooseTarget extends InheritedWidget {

  final int groupIndex;
  final int connectionIndex;


  const ConnectionsGroupsChooseTarget ({
    super.key,
    required this.groupIndex,
    required this.connectionIndex,
    required super.child
  });


  static ConnectionsGroupsChooseTarget of (BuildContext context) {

    final ConnectionsGroupsChooseTarget? target = context.dependOnInheritedWidgetOfExactType <ConnectionsGroupsChooseTarget> ();

    assert (target != null, 'ConnectionsGroupsChooseTarget not found');


    return target!;

  }


  @override bool updateShouldNotify (covariant ConnectionsGroupsChooseTarget oldWidget) {

    return (

      (oldWidget.groupIndex != groupIndex) ||
      (oldWidget.connectionIndex != connectionIndex)

    );

  }

}