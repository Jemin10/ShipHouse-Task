import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shiphouse_demo/routes/navigation.dart';
import 'package:shiphouse_demo/ui/themes/app_colors.dart';
import 'package:shiphouse_demo/ui/widgets/app_text.dart';
import 'package:shiphouse_demo/utils/app_assets.dart';
import 'package:shiphouse_demo/utils/app_strings.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.isBackArrow = true,
    this.centerTitle = false,
    this.title,
    this.actions,
  });

  final bool isBackArrow, centerTitle;
  final String? title;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.light,
        statusBarColor: Colors.transparent,
      ),
      backgroundColor: AppColors.bg,
      leadingWidth: 56.w,
      leading: Container(
        margin: EdgeInsets.only(left: 14.w),
        child: isBackArrow
            ? Center(
                child: IconButton(
                  onPressed: Navigation.pop,
                  padding: EdgeInsets.zero,
                  style: IconButton.styleFrom(
                    fixedSize: Size(40.w, 40.w),
                    padding: EdgeInsets.zero,
                    side: BorderSide(color: AppColors.borderGray),
                  ),
                  icon: Center(child: SvgPicture.asset(IconAsset.back, height: 22.h)),
                ),
              )
            : Center(
                child: Container(
                  height: 40.w,
                  width: 40.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                    color: AppColors.primary,
                  ),
                  child: Center(child: SvgPicture.asset(IconAsset.box, height: 24.h)),
                ),
              ),
      ),
      titleSpacing: 10.w,
      title: title != null
          ? AppText(text: title ?? "", fontSize: 18.sp, fontWeight: FontWeight.w600)
          : Column(
              spacing: 2.h,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(text: AppStrings.shihouse, fontSize: 18.sp, fontWeight: FontWeight.w700),
                AppText(
                  text: AppStrings.manageYourOrders,
                  fontSize: 14.sp,
                  color: AppColors.secText,
                  fontWeight: FontWeight.w400,
                ),
              ],
            ),
      toolbarHeight: 60.h,
      centerTitle: centerTitle,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(60.h);
}
