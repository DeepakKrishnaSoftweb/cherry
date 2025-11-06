import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';

class NetworkController extends GetxController {
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription _subscription;

  var isOnline = true.obs;

  @override
  void onInit() {
    super.onInit();

    _subscription = _connectivity.onConnectivityChanged.listen((result) async {
      if (result.contains(ConnectivityResult.none)) {
        isOnline.value = false;
      } else {
        isOnline.value = true;
        reloadCurrentRoute();
      }
    });
  }

  void retryCurrentRoute() {
    _subscription = _connectivity.onConnectivityChanged.listen((result) async {
      if (result.contains(ConnectivityResult.none)) {
        isOnline.value = false;
      } else {
        isOnline.value = true;
        reloadCurrentRoute();
      }
    });
  }

  void reloadCurrentRoute() {
    final currentRoute = Get.currentRoute;
    if (currentRoute.isNotEmpty) {
      Get.offAllNamed(currentRoute);
    }
  }

  @override
  void onClose() {
    _subscription.cancel();
    super.onClose();
  }
}
