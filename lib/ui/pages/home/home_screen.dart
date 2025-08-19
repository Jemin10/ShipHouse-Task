import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:shiphouse_demo/controllers/home_controller.dart';
import 'package:shiphouse_demo/ui/pages/home/widgets/common_product_box.dart';
import 'package:shiphouse_demo/ui/themes/app_colors.dart';
import 'package:shiphouse_demo/ui/widgets/app_text.dart';
import 'package:shiphouse_demo/ui/widgets/conditional_widget.dart';
import 'package:shiphouse_demo/ui/widgets/custom_app_bar.dart';
import 'package:shiphouse_demo/ui/widgets/custom_loading_widget.dart';
import 'package:shiphouse_demo/ui/widgets/custom_state_view.dart';
import 'package:shiphouse_demo/utils/app_assets.dart';
import 'package:shiphouse_demo/utils/app_strings.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final HomeController _controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: CustomAppBar(
            isBackArrow: false,
            actions: [
              /// ADD PRODUCT
              IconButton(
                onPressed: _controller.onAddTap,
                padding: EdgeInsets.zero,
                style: IconButton.styleFrom(
                  fixedSize: Size(40.w, 40.w),
                  padding: EdgeInsets.zero,
                  backgroundColor: AppColors.primary,
                ),
                icon: Center(child: SvgPicture.asset(IconAsset.addBox, height: 22.h)),
              ),
              12.w.horizontalSpace,
            ],
          ),
          body: Obx(
            () => CustomStateView(
              isLoading: _controller.isLoading,
              isEmpty: _controller.products.isEmpty.obs,
              loader: Center(child: CustomLoadingWidget(color: AppColors.primary)),
              emptyView: Column(
                spacing: 8.h,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: AppText(text: AppStrings.noProducts, fontSize: 24.sp, fontWeight: FontWeight.w800),
                  ),
                  Center(
                    child: AppText(
                      text: AppStrings.noProductsSubtitle,
                      color: AppColors.secText,
                      textAlign: TextAlign.center,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(16.w),
                      child: AppText(
                        text: AppStrings.yourProducts,
                        fontWeight: FontWeight.w700,
                        fontSize: 18.sp,
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: _controller.products.length,
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        itemBuilder: (context, index) {
                          final product = _controller.products[index];

                          return CommonProductBox(
                            onEditTap: () => _controller.onEditTap(product),
                            onDeleteTap: () => _controller.onDeleteTap(product),
                            product: product,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Obx(() => If(condition: _controller.isUpdating.isTrue, child: (context) => OverlayLoader())),
      ],
    );
  }
}
