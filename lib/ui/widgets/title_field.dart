import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shiphouse_demo/ui/widgets/app_text.dart';

class TitleFieldWidget extends StatelessWidget {
  const TitleFieldWidget({super.key, required this.field, required this.title});

  final Widget field;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(text: title, fontWeight: FontWeight.w500, fontSize: 14.sp),
        6.h.verticalSpace,
        field,
        12.h.verticalSpace,
      ],
    );
  }
}
