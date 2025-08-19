import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shiphouse_demo/controllers/splash_controller.dart';
import 'package:shiphouse_demo/ui/themes/app_colors.dart';
import 'package:shiphouse_demo/ui/widgets/app_text.dart';
import 'package:shiphouse_demo/utils/app_assets.dart';
import 'package:shiphouse_demo/utils/app_strings.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  final SplashController splashController = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<SplashController>(
        builder: (controller) => AnimatedScale(
          scale: controller.animate ? 1.0 : 0.6,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeOutBack,
          child: AnimatedOpacity(
            opacity: controller.animate ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 800),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: Image.asset(ImageAsset.appLogo, height: 200.h, width: 200.h),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 24.h, bottom: 6.h),
                  child: AppText(text: AppStrings.shihouse, fontSize: 36.sp, fontWeight: FontWeight.bold),
                ),
                AppText(text: AppStrings.manageYourOrders, fontSize: 16.sp, color: AppColors.secText),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
