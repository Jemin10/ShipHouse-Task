import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:shiphouse_demo/controllers/product_form_controller.dart';
import 'package:shiphouse_demo/ui/themes/app_colors.dart';
import 'package:shiphouse_demo/ui/widgets/app_text.dart';
import 'package:shiphouse_demo/ui/widgets/custom_button.dart';
import 'package:shiphouse_demo/ui/widgets/custom_text_field.dart';
import 'package:shiphouse_demo/ui/widgets/title_field.dart';
import 'package:shiphouse_demo/utils/app_assets.dart';
import 'package:shiphouse_demo/utils/app_input_formatters.dart';
import 'package:shiphouse_demo/utils/app_strings.dart';
import 'package:shiphouse_demo/utils/validation_utils.dart';

class ProductForm1 extends StatelessWidget {
  ProductForm1({super.key});

  final ProductFormController _controller = Get.find<ProductFormController>();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Container(
        width: double.maxFinite,
        margin: EdgeInsets.symmetric(horizontal: 16.w),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.borderGray),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Obx(
          () => Form(
            key: _controller.form1Key,
            autovalidateMode: _controller.form1AutoValidateMode.value,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(text: AppStrings.basicDetails),
                2.h.verticalSpace,
                AppText(
                  text: AppStrings.basicDetailsSubTitle,
                  fontWeight: FontWeight.w400,
                  fontSize: 12.sp,
                  color: AppColors.secText,
                ),
                16.h.verticalSpace,
                TitleFieldWidget(
                  title: AppStrings.prodName,
                  field: CustomTextField(
                    controller: _controller.nameController,
                    hintText: AppStrings.enterProdName,
                    keyboardType: TextInputType.name,
                    validator: (value) => ValidationUtils.empty(value, AppStrings.prodNameReq),
                  ),
                ),
                TitleFieldWidget(
                  title: AppStrings.category,
                  field: CustomTextField(
                    controller: _controller.categoryController,
                    hintText: AppStrings.enterCategory,
                    keyboardType: TextInputType.name,
                    validator: (value) => ValidationUtils.empty(value, AppStrings.categoryReq),
                  ),
                ),
                TitleFieldWidget(
                  title: AppStrings.desc,
                  field: CustomTextField(
                    controller: _controller.descController,
                    hintText: AppStrings.enterDesc,
                    keyboardType: TextInputType.name,
                    textCapitalization: TextCapitalization.sentences,
                    maxLine: 4,
                    validator: (value) => ValidationUtils.empty(value, AppStrings.descReq),
                  ),
                ),
                20.h.verticalSpace,
                CustomButton(
                  onTap: _controller.onFirstNextTap,
                  title: AppStrings.next,
                  endIcon: SvgPicture.asset(IconAsset.arrowRight, height: 24.h),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProductForm2 extends StatelessWidget {
  ProductForm2({super.key});

  final ProductFormController _controller = Get.find<ProductFormController>();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Container(
        width: double.maxFinite,
        margin: EdgeInsets.symmetric(horizontal: 16.w),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.borderGray),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Obx(
          () => Form(
            key: _controller.form2Key,
            autovalidateMode: _controller.form2AutoValidateMode.value,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(text: AppStrings.productVar),
                2.h.verticalSpace,
                AppText(
                  text: AppStrings.productVarSubTitle,
                  fontWeight: FontWeight.w400,
                  fontSize: 12.sp,
                  color: AppColors.secText,
                ),
                16.h.verticalSpace,
                GetBuilder<ProductFormController>(
                  builder: (controller) => ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: _controller.productVariants.length,
                    itemBuilder: (context, index) {
                      final option = _controller.productVariants[index];

                      return Container(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                        decoration: BoxDecoration(
                          color: AppColors.cardVariant,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Column(
                          children: [
                            TitleFieldWidget(
                              title: "${AppStrings.optName} ${index + 1}",
                              field: CustomTextField(
                                controller: option.title,
                                hintText: AppStrings.optName,
                                keyboardType: TextInputType.name,
                                validator: (value) =>
                                    ValidationUtils.empty(value, "${AppStrings.optName} ${index + 1}"),
                              ),
                            ),
                            TitleFieldWidget(
                              title: AppStrings.optValues,
                              field: Column(
                                spacing: 8.h,
                                children: List.generate(option.types.length, (subIndex) {
                                  final value = option.types[subIndex];

                                  return Row(
                                    spacing: 8.w,
                                    children: [
                                      Expanded(
                                        child: CustomTextField(
                                          controller: value.valueTitle,
                                          hintText: AppStrings.optValueName,
                                          keyboardType: TextInputType.name,
                                          validator: (value) =>
                                              ValidationUtils.empty(value, AppStrings.optValueNameReq),
                                        ),
                                      ),
                                      if (option.types.length.isGreaterThan(1))
                                        IconButton(
                                          onPressed: () => _controller.onDeleteValue(index, subIndex),
                                          style: IconButton.styleFrom(
                                            fixedSize: Size(40.h, 40.h),
                                            backgroundColor: AppColors.red,
                                          ),
                                          icon: SvgPicture.asset(IconAsset.delete, height: 22.h),
                                        ),
                                    ],
                                  );
                                }),
                              ),
                            ),
                            Row(
                              spacing: 16.w,
                              children: [
                                Expanded(
                                  child: CustomButton(
                                    onTap: () => _controller.onAddValue(index),
                                    height: 40.h,
                                    title: AppStrings.addValue,
                                    fontSize: 14.sp,
                                  ),
                                ),
                                if (_controller.productVariants.length.isGreaterThan(1))
                                  Expanded(
                                    child: CustomButton(
                                      onTap: () => _controller.onDeleteOption(index),
                                      height: 40.h,
                                      title: AppStrings.delete,
                                      color: AppColors.red,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => 12.h.verticalSpace,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 20.h, bottom: 16.h),
                  child: CustomOutlinedButton(
                    onTap: _controller.onAddOption,
                    title: AppStrings.addOption,
                    startIcon: SvgPicture.asset(IconAsset.add, height: 28.h),
                  ),
                ),
                Row(
                  spacing: 16.w,
                  children: [
                    Expanded(
                      flex: 1,
                      child: CustomOutlinedButton(onTap: _controller.redirectToBack, title: AppStrings.back),
                    ),
                    Expanded(
                      flex: 2,
                      child: CustomButton(
                        onTap: _controller.onSecondNextTap,
                        title: AppStrings.next,
                        endIcon: SvgPicture.asset(IconAsset.arrowRight, height: 24.h),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProductForm3 extends StatelessWidget {
  ProductForm3({super.key});

  final ProductFormController _controller = Get.find<ProductFormController>();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Container(
        width: double.maxFinite,
        margin: EdgeInsets.symmetric(horizontal: 16.w),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.borderGray),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Obx(
          () => Form(
            key: _controller.form3Key,
            autovalidateMode: _controller.form3AutoValidateMode.value,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(text: AppStrings.priceStock),
                2.h.verticalSpace,
                AppText(
                  text: AppStrings.priceStockSubTitle,
                  fontWeight: FontWeight.w400,
                  fontSize: 12.sp,
                  color: AppColors.secText,
                ),
                16.h.verticalSpace,
                GetBuilder<ProductFormController>(
                  builder: (controller) => ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: _controller.productVariants.length,
                    itemBuilder: (context, index) {
                      final option = _controller.productVariants[index];

                      return ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: option.types.length,
                        itemBuilder: (context, subIndex) {
                          final value = option.types[subIndex];

                          return Column(
                            children: [
                              Row(
                                spacing: 8.w,
                                children: [
                                  Container(
                                    height: 40.w,
                                    width: 40.w,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6.r),
                                      color: AppColors.primary,
                                    ),
                                    child: Center(child: SvgPicture.asset(IconAsset.box, height: 24.h)),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        AppText(text: option.title.text, fontSize: 14.sp),
                                        AppText(
                                          text: value.valueTitle.text,
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.gray,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              12.h.verticalSpace,
                              TitleFieldWidget(
                                title: AppStrings.price,
                                field: CustomTextField(
                                  controller: value.details.price,
                                  hintText: AppStrings.priceHint,
                                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                                    PriceInputFormatter(),
                                  ],
                                  validator: (value) => ValidationUtils.price(value),
                                ),
                              ),
                              TitleFieldWidget(
                                title: AppStrings.availInventory,
                                field: CustomTextField(
                                  controller: value.details.stock,
                                  hintText: AppStrings.inventoryHint,
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                  validator: (value) => ValidationUtils.inventory(value),
                                ),
                              ),
                              TitleFieldWidget(
                                title: AppStrings.sku,
                                field: CustomTextField(
                                  controller: value.details.sku,
                                  hintText: AppStrings.skuHint,
                                  inputFormatters: [SKUInputFormatter()],
                                  textCapitalization: TextCapitalization.characters,
                                  validator: (value) => ValidationUtils.sku(value),
                                ),
                              ),
                              TitleFieldWidget(
                                title: AppStrings.barcode,
                                field: CustomTextField(
                                  controller: value.details.barcode,
                                  hintText: AppStrings.barcodeHint,
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [BarcodeInputFormatter()],
                                  validator: (value) => ValidationUtils.barcode(value),
                                ),
                              ),
                              if (option.types.length.isGreaterThan(1))
                                CustomButton(
                                  onTap: () => _controller.onDeleteValue(index, subIndex),
                                  height: 40.h,
                                  width: 100.w,
                                  title: AppStrings.delete,
                                  color: AppColors.red,
                                  fontSize: 14.sp,
                                ),
                            ],
                          );
                        },
                        separatorBuilder: (context, subIndex) =>
                            Divider(height: 25.h, thickness: 1.h, color: AppColors.primary),
                      );
                    },
                    separatorBuilder: (context, index) =>
                        Divider(height: 25.h, thickness: 1.h, color: AppColors.primary),
                  ),
                ),
                20.h.verticalSpace,
                Row(
                  spacing: 16.w,
                  children: [
                    Expanded(
                      flex: 1,
                      child: CustomOutlinedButton(onTap: _controller.redirectToBack, title: AppStrings.back),
                    ),
                    Expanded(
                      flex: 2,
                      child: CustomButton(
                        onTap: _controller.onContinueTap,
                        isLoading: _controller.isLoading.isTrue,
                        title: _controller.isEdit.isTrue ? AppStrings.update : AppStrings.continueText,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
