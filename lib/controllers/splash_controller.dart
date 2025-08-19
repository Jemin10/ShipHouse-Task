import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shiphouse_demo/routes/app_routes.dart';
import 'package:shiphouse_demo/routes/navigation.dart';

class SplashController extends GetxController {
  bool animate = false;

  @override
  void onInit() {
    super.onInit();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(milliseconds: 300), () {
        animate = true;
        update();
      });

      await Future.delayed(const Duration(seconds: 2), () => Navigation.replaceAll(AppRoutes.home));
    });
  }
}
