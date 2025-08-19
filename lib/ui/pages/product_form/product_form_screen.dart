import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shiphouse_demo/controllers/product_form_controller.dart';
import 'package:shiphouse_demo/ui/pages/product_form/widgets/product_forms.dart';
import 'package:shiphouse_demo/ui/themes/app_colors.dart';
import 'package:shiphouse_demo/ui/widgets/app_text.dart';
import 'package:shiphouse_demo/ui/widgets/custom_app_bar.dart';
import 'package:shiphouse_demo/utils/app_strings.dart';

class ProductFormScreen extends StatelessWidget {
  ProductFormScreen({super.key});

  final ProductFormController _controller = Get.put(ProductFormController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: AppStrings.addProduct, centerTitle: true),
      body: Column(
        children: [
          Container(
            width: double.maxFinite,
            margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.borderGray),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: ListenableBuilder(
              listenable: _controller.pageController,
              builder: (context, child) {
                int currentPage = _controller.pageController.hasClients
                    ? (_controller.pageController.page ?? 0).round()
                    : 0;

                return Column(
                  spacing: 10.h,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppText(text: "Step ${currentPage + 1} of 3", fontWeight: FontWeight.w700),
                        AppText(
                          text: currentPage == 1
                              ? AppStrings.productVar
                              : currentPage == 2
                              ? AppStrings.priceStock
                              : AppStrings.basicDetails,
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                          color: AppColors.secText,
                        ),
                      ],
                    ),
                    Row(
                      spacing: 4.w,
                      children: List.generate(
                        3,
                        (index) => Expanded(
                          child: Container(
                            height: 8.h,
                            width: double.maxFinite,
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: currentPage >= index ? 1 : 0.3),
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          Expanded(
            child: SafeArea(
              child: PageView.builder(
                controller: _controller.pageController,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 3,
                itemBuilder: (context, index) =>
                    IndexedStack(index: index, children: [ProductForm1(), ProductForm2(), ProductForm3()]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
