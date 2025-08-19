import 'package:shiphouse_demo/utils/app_strings.dart';

class ValidationUtils {
  static String? empty(String? value, String errorMessage) {
    if (value == null || value.trim().isEmpty) {
      return errorMessage;
    }
    return null;
  }

  static String? price(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.priceReq;
    }
    final price = double.tryParse(value);
    if (price == null) {
      return AppStrings.invalidPrice;
    }
    if (price <= 0) {
      return AppStrings.priceMoreThanZero;
    }
    return null;
  }

  static String? inventory(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.inventoryReq;
    }
    final stock = int.tryParse(value);
    if (stock == null) {
      return AppStrings.invalidPrice;
    }
    return null;
  }

  static String? sku(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.skuReq;
    }
    if (value.length != 8) {
      return AppStrings.skuLength;
    }
    final regex = RegExp(r'^[A-Z]{4}[0-9]{3}[A-Z]$');
    if (!regex.hasMatch(value)) {
      return AppStrings.skuReq;
    }
    return null;
  }

  static String? barcode(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.barcodeReq;
    }
    final regex = RegExp(r'^\d{5}-\d{5}$');
    if (!regex.hasMatch(value)) {
      return AppStrings.barcodeFormatError;
    }
    return null;
  }
}
