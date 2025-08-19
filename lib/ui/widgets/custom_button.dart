import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shiphouse_demo/ui/themes/app_colors.dart';
import 'package:shiphouse_demo/ui/widgets/app_text.dart';
import 'package:shiphouse_demo/ui/widgets/custom_loading_widget.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.isLoading = false,
    required this.title,
    this.startIcon,
    this.endIcon,
    required this.onTap,
    this.width,
    this.height,
    this.fontSize,
    this.color,
  });

  final bool isLoading;
  final String title;
  final Widget? startIcon, endIcon;
  final double? width, height, fontSize;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: isLoading ? () {} : onTap,
      style: FilledButton.styleFrom(
        backgroundColor: color ?? AppColors.primary,
        fixedSize: Size(width ?? double.maxFinite, height ?? 44.h),
      ),
      child: isLoading
          ? Center(
              child: CustomLoadingWidget(size: 22.h, color: AppColors.text),
            )
          : Row(
              spacing: 8.w,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (startIcon != null) startIcon ?? SizedBox.shrink(),
                AppText(text: title, fontWeight: FontWeight.w700, fontSize: fontSize ?? 16.sp),
                if (endIcon != null) endIcon ?? SizedBox.shrink(),
              ],
            ),
    );
  }
}

class CustomOutlinedButton extends StatelessWidget {
  const CustomOutlinedButton({
    super.key,
    this.isLoading = false,
    required this.title,
    this.startIcon,
    this.endIcon,
    required this.onTap,
    this.width,
    this.height,
  });

  final bool isLoading;
  final String title;
  final Widget? startIcon, endIcon;
  final double? width, height;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: isLoading ? () {} : onTap,
      style: OutlinedButton.styleFrom(
        fixedSize: Size(width ?? double.maxFinite, height ?? 44.h),
        side: BorderSide(color: AppColors.text),
      ),
      child: isLoading
          ? Center(
              child: CustomLoadingWidget(size: 22.h, color: AppColors.text),
            )
          : Row(
              spacing: 8.w,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (startIcon != null) startIcon ?? SizedBox.shrink(),
                AppText(text: title, fontWeight: FontWeight.w700),
                if (endIcon != null) endIcon ?? SizedBox.shrink(),
              ],
            ),
    );
  }
}
