// Network state provider

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:connectivity_plus/connectivity_plus.dart';



final StreamProvider <bool> networkProvider = StreamProvider ((ref) async* {

  final Connectivity connectivity = Connectivity ();


  bool evaluate (List <ConnectivityResult> results) {

    return results.any ((r) => (r != ConnectivityResult.none));

  }


  yield evaluate (await connectivity.checkConnectivity ());


  await for (final List <ConnectivityResult> results in connectivity.onConnectivityChanged) {

    yield evaluate (results);

  }

});



final StreamProvider <List <ConnectivityResult>> connectivityProvider = StreamProvider ((ref) async* {

  final Connectivity connectivity = Connectivity ();


  yield await connectivity.checkConnectivity ();


  await for (final List <ConnectivityResult> results in connectivity.onConnectivityChanged) {

    yield results;

  }

});