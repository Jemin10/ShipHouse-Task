import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shiphouse_demo/ui/themes/app_colors.dart';

class CustomLoadingWidget extends StatelessWidget {
  const CustomLoadingWidget({super.key, this.color, this.size, this.strokeWidth});

  final double? size;
  final double? strokeWidth;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Center(
        child: CircularProgressIndicator(strokeWidth: strokeWidth ?? 2.5.w, color: color),
      ),
    );
  }
}

class OverlayLoader extends StatelessWidget {
  const OverlayLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.maxFinite,
      width: double.maxFinite,
      color: AppColors.black.withValues(alpha: 0.5),
      child: Center(child: CustomLoadingWidget(color: AppColors.primary)),
    );
  }
}

class PaginationLoader extends StatelessWidget {
  const PaginationLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 60.w,
        width: 60.w,
        child: Center(
          child: SizedBox(
            height: 25.w,
            width: 25.w,
            child: Center(
              child: CircularProgressIndicator(strokeWidth: 2.5.w, color: AppColors.primary),
            ),
          ),
        ),
      ),
    );
  }
}
