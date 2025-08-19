import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shiphouse_demo/data/models/product.dart';
import 'package:shiphouse_demo/ui/themes/app_colors.dart';
import 'package:shiphouse_demo/ui/widgets/app_text.dart';
import 'package:shiphouse_demo/ui/widgets/custom_button.dart';
import 'package:shiphouse_demo/utils/app_assets.dart';
import 'package:shiphouse_demo/utils/app_strings.dart';

class CommonProductBox extends StatelessWidget {
  const CommonProductBox({
    super.key,
    required this.product,
    required this.onEditTap,
    required this.onDeleteTap,
  });

  final ProductModel product;
  final VoidCallback onEditTap, onDeleteTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.borderGray),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(text: product.name ?? "", fontWeight: FontWeight.w600),
          Padding(
            padding: EdgeInsets.only(top: 6.h, bottom: 8.h),
            child: AppText(
              text: product.category ?? "",
              fontWeight: FontWeight.w400,
              fontSize: 14.sp,
              color: AppColors.secText,
            ),
          ),
          RichText(
            text: TextSpan(
              children: [
                WidgetSpan(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40.r),
                      color: AppColors.primary.withValues(alpha: 0.3),
                      border: Border.all(color: AppColors.primary),
                    ),
                    child: IntrinsicWidth(
                      child: Row(
                        children: [
                          AppText(
                            text: "${product.getTotalVariantsAndStock()["total_variants"]}\t",
                            fontWeight: FontWeight.w700,
                            fontSize: 14.sp,
                          ),
                          AppText(text: AppStrings.variants, fontWeight: FontWeight.w400, fontSize: 12.sp),
                        ],
                      ),
                    ),
                  ),
                ),
                WidgetSpan(child: 12.w.horizontalSpace),
                WidgetSpan(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40.r),
                      color: AppColors.primary.withValues(alpha: 0.3),
                      border: Border.all(color: AppColors.primary),
                    ),
                    child: IntrinsicWidth(
                      child: Row(
                        children: [
                          AppText(
                            text: "${product.getTotalVariantsAndStock()["total_stock"]}\t",
                            fontWeight: FontWeight.w700,
                            fontSize: 14.sp,
                          ),
                          AppText(text: AppStrings.inStock, fontWeight: FontWeight.w400, fontSize: 12.sp),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          10.h.verticalSpace,
          Row(
            spacing: 16.w,
            children: [
              Expanded(
                child: CustomButton(
                  onTap: onEditTap,
                  height: 40.h,
                  title: AppStrings.edit,
                  startIcon: SvgPicture.asset(IconAsset.edit, height: 24.h),
                ),
              ),
              Expanded(
                child: CustomButton(
                  onTap: onDeleteTap,
                  color: AppColors.red,
                  height: 40.h,
                  title: AppStrings.delete,
                  startIcon: SvgPicture.asset(IconAsset.delete, height: 24.h),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

extension ProductModelExtensions on ProductModel {
  /// Returns a tuple (totalVariants, totalStock)
  Map<String, int> getTotalVariantsAndStock() {
    int totalVariants = 0;
    int totalStock = 0;

    if (variants != null) {
      for (final variant in variants!) {
        if (variant.variantTypes != null) {
          for (final variantType in variant.variantTypes!) {
            totalVariants++;
            final stockStr = variantType.details?.stock;
            if (stockStr != null && stockStr.isNotEmpty) {
              final stock = int.tryParse(stockStr) ?? 0;
              totalStock += stock;
            }
          }
        }
      }
    }

    return {"total_variants": totalVariants, "total_stock": totalStock};
  }
}
