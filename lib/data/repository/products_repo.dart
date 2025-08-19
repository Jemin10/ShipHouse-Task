import 'dart:convert';

import 'package:shiphouse_demo/data/models/product.dart';
import 'package:shiphouse_demo/preference/app_preferences.dart';
import 'package:shiphouse_demo/preference/pref_keys.dart';

class ProductsRepo {
  /// ADD
  static Future addProduct(ProductModel product) async {
    final products = await getProducts();
    products.add(product);

    await storeProducts(products);
  }

  /// EDIT
  static Future editProduct(ProductModel product) async {
    final products = await getProducts();
    final index = products.indexWhere((p) => p.id == product.id);

    if (index != -1) {
      products[index] = product;
      await storeProducts(products);
    }
  }

  /// DELETE
  static Future deleteProduct(String id) async {
    final products = await getProducts();
    products.removeWhere((p) => p.id == id);

    await storeProducts(products);
  }

  /// GET
  static Future<List<ProductModel>> getProducts() async {
    final jsonString = AppPreference.getString(PrefKeys.products);

    if (jsonString.isEmpty) return [];

    final List decoded = jsonDecode(jsonString);

    return decoded.map((e) => ProductModel.fromJson(e)).toList();
  }

  /// STORE
  static Future storeProducts(List<ProductModel> products) async {
    final jsonString = jsonEncode(products.map((e) => e.toJson()).toList());

    await AppPreference.setString(PrefKeys.products, jsonString);
  }
}
