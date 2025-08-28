import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'dart:async';

class ConnectivityService {
  StreamSubscription<InternetStatus>? _internetSubscription;

  final InternetConnection _internetChecker = InternetConnection();

  Future<bool> isConnected() async {
    final networkResults = await Connectivity().checkConnectivity();

    if (networkResults.contains(ConnectivityResult.none)) {
      return false;
    }

    return await _internetChecker.hasInternetAccess;
  }

  void listenForConnection(Function onConnected) {
    _internetSubscription?.cancel();

    _internetSubscription = _internetChecker.onStatusChange.listen((status) {
      if (status == InternetStatus.connected) {
        onConnected();
      }
      // else if (status == InternetConnectionStatus.disconnected) {
      //   print('Internet is disconnected');
      // }
    });
  }

  void dispose() {
    _internetSubscription?.cancel();
  }
}
