// Connection provider

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:linette/app/providers/network/network.dart';



enum ConnectionStatus {

  disconnected,
  connecting,
  autoConnecting,
  connected

}



final NotifierProvider <ConnectionNotifier, ConnectionStatus> connectionProvider = NotifierProvider (ConnectionNotifier.new);



class ConnectionNotifier extends Notifier <ConnectionStatus> {

  static const Duration _connectingDuration = Duration (milliseconds: 2500);  // Временная заглушка, позже заменится реальным подтверждением от сети
  static const Duration _autoStartDelay = Duration (milliseconds: 1000);

  static bool _hasAutoStarted = false;


  Timer? _timer;


  @override ConnectionStatus build () {

    ref.onDispose (_cancel);


    return ConnectionStatus.disconnected;

  }


  void _cancel () {

    _timer?.cancel ();

    _timer = null;

  }


  void connect ({bool autoStart = false}) {

    if (state != ConnectionStatus.disconnected) {

      return;

    }


    _cancel ();


    state = (autoStart)
      ? ConnectionStatus.autoConnecting
      : ConnectionStatus.connecting;


    _timer = Timer (_connectingDuration, () {

      state = ConnectionStatus.connected;

    });

  }


  void disconnect () {

    _cancel ();


    state = ConnectionStatus.disconnected;

  }


  void toggle () {

    if (state == ConnectionStatus.disconnected) {

      connect ();

    }

    else {

      disconnect ();

    }

  }


  void setStatus (ConnectionStatus status) {  // Для будущих внешних сигналов (Wi-Fi, VPN и тд)

    _cancel ();


    state = status;

  }


  void tryAutoStart ({required bool enabled, void Function ()? onNoInternet}) {

    if (_hasAutoStarted) {

      return;

    }


    _hasAutoStarted = true;


    if (enabled) {

      _timer = Timer (_autoStartDelay, () {

        final bool hasInternet = ref.read(networkProvider).valueOrNull ?? true;


        if (!hasInternet) {

          onNoInternet?.call ();


          return;

        }


        connect (autoStart: true);

      });

    }

  }

}



final Provider <GlobalKey> connectionAnchorKeyProvider = Provider ((ref) => GlobalKey (debugLabel: 'connectionAnchor'));