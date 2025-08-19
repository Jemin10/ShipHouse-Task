import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shiphouse_demo/data/models/product.dart';
import 'package:shiphouse_demo/data/repository/products_repo.dart';
import 'package:shiphouse_demo/routes/app_routes.dart';
import 'package:shiphouse_demo/routes/navigation.dart';

class HomeController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) async => await getProducts());
  }

  RxBool isLoading = false.obs;
  RxBool isUpdating = false.obs;

  RxList<ProductModel> products = <ProductModel>[].obs;

  /// GET
  Future<void> getProducts({bool isSilent = false}) async {
    try {
      if (!isSilent) {
        isLoading.value = true;
      }

      products.clear();
      products.value = await ProductsRepo.getProducts();
    } catch (_) {
      isLoading.value = false;
    } finally {
      isLoading.value = false;
    }
  }

  /// ADD
  Future<void> onAddTap() async {
    final result = await Navigation.pushNamed(AppRoutes.productForm);

    if (result != null && result["success"] == true) {
      await getProducts();
    }
  }

  /// EDIT
  Future<void> onEditTap(ProductModel product) async {
    final result = await Navigation.pushNamed(AppRoutes.productForm, arg: {"product": product});

    if (result != null && result["success"] == true) {
      await getProducts();
    }
  }

  /// DELETE
  Future<void> onDeleteTap(ProductModel product) async {
    try {
      isUpdating.value = true;

      await ProductsRepo.deleteProduct(product.id ?? "");
      await getProducts(isSilent: true);
    } catch (_) {
      isUpdating.value = false;
    } finally {
      isUpdating.value = false;
    }
  }
}
