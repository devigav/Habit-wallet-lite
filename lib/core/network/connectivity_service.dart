import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkInfo {
  final Connectivity _connectivity = Connectivity();

  final _controller = StreamController<bool>.broadcast();

  bool _lastStatus = false;

  Stream<bool> get onStatusChange => _controller.stream;

  bool get isConnectedSync => _lastStatus;

  NetworkInfo() {
    _init(); 
  }

  Future<void> _init() async {
    final result = await _connectivity.checkConnectivity();
    _lastStatus = result != ConnectivityResult.none;
    _controller.add(_lastStatus);

    _connectivity.onConnectivityChanged.listen((result) {
      final isOnline = result != ConnectivityResult.none;
      _lastStatus = isOnline;
      _controller.add(isOnline);
    });
  }

  Future<bool> get isConnected async {
    final result = await _connectivity.checkConnectivity();
    return result != ConnectivityResult.none;
  }

  void dispose() {
    _controller.close();
  }
}
