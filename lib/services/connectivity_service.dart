import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';

import '../utils/error_handler.dart';

class ConnectivityService extends GetxService {
  final Connectivity _connectivity = Connectivity();
  final RxBool isConnected = true.obs;

  @override
  void onInit() {
    super.onInit();
    _initConnectivity();
    _setupListeners();
  }

  Future<void> _initConnectivity() async {
    final result = await _connectivity.checkConnectivity();
    isConnected.value = result != ConnectivityResult.none;
  }

  void _setupListeners() {
    _connectivity.onConnectivityChanged.listen((result) {
      isConnected.value = result != ConnectivityResult.none;

      if (!isConnected.value) {
        ErrorHandler.showError('No internet connection', null);
      }
    });
  }

  Future<bool> checkConnection() async {
    final result = await _connectivity.checkConnectivity();
    return result != ConnectivityResult.none;
  }
}