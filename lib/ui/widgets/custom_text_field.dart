import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shiphouse_demo/ui/themes/app_colors.dart';
import 'package:shiphouse_demo/utils/constants.dart';
import 'package:shiphouse_demo/utils/helpers.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.textCapitalization,
    required this.controller,
    this.inputFormatters,
    this.onChanged,
    this.keyboardType,
    this.maxLine,
    this.maxLength,
    this.minLines,
    this.focusNode,
    this.validator,
    this.prefix,
    this.suffix,
    this.hintText,
  });

  final TextCapitalization? textCapitalization;
  final TextEditingController controller;
  final List<TextInputFormatter>? inputFormatters;
  final Function(String)? onChanged;
  final TextInputType? keyboardType;
  final int? maxLine, maxLength, minLines;
  final FocusNode? focusNode;
  final String? Function(String?)? validator;
  final Widget? prefix, suffix;
  final String? hintText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: TextStyle(
        color: AppColors.white,
        fontWeight: FontWeight.w500,
        fontSize: 15.sp,
        fontFamily: AppFonts.poppins,
      ),
      inputFormatters: inputFormatters,
      onChanged: onChanged,
      controller: controller,
      maxLines: maxLine ?? 1,
      minLines: minLines,
      maxLength: maxLength,
      keyboardType: keyboardType,
      focusNode: focusNode,
      textAlignVertical: TextAlignVertical.center,
      cursorColor: AppColors.primary,
      textAlign: TextAlign.start,
      textCapitalization: textCapitalization ?? TextCapitalization.words,
      onTapOutside: (event) => Helpers.hideKeyboardInApp(context),
      validator: validator,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        prefixIcon: prefix,
        suffixIcon: suffix,
        counterText: "",
        hintText: hintText,
        hintStyle: TextStyle(
          color: AppColors.gray,
          fontWeight: FontWeight.w400,
          fontSize: 14.sp,
          fontFamily: AppFonts.poppins,
        ),
        errorStyle: TextStyle(
          color: AppColors.red,
          fontWeight: FontWeight.w400,
          fontSize: 12.sp,
          fontFamily: AppFonts.poppins,
        ),
        errorMaxLines: 3,
        filled: true,
        fillColor: Colors.transparent,
        contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.r)),
          borderSide: BorderSide(color: AppColors.borderGray),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.r)),
          borderSide: BorderSide(color: AppColors.borderGray),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.r)),
          borderSide: BorderSide(color: AppColors.primary),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.r)),
          borderSide: BorderSide(color: AppColors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.r)),
          borderSide: BorderSide(color: AppColors.red),
        ),
      ),
    );
  }
}
