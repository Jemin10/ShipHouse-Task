import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomStateView extends StatelessWidget {
  final RxBool isLoading, isEmpty;
  final Widget loader, emptyView, child;

  const CustomStateView({
    super.key,
    required this.isLoading,
    required this.isEmpty,
    this.loader = const SizedBox(),
    this.emptyView = const SizedBox(),
    this.child = const SizedBox(),
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (isLoading.isTrue) {
        return loader;
      } else if (isEmpty.isTrue) {
        return emptyView;
      } else {
        return child;
      }
    });
  }
}
