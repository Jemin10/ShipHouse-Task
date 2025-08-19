import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shiphouse_demo/data/models/product.dart';
import 'package:shiphouse_demo/data/repository/products_repo.dart';
import 'package:shiphouse_demo/routes/navigation.dart';

class ProductFormController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      var args = Get.arguments;

      if (args != null) {
        argsProduct.value = await args["product"];
        isEdit.value = await args["product"] != null;
      }

      if (isEdit.isTrue) {
        await fillEditForm();
      } else {
        productVariants.add(
          ProductVariantFormModel(
            title: TextEditingController(),
            types: [
              VariantTypeFormModel(
                valueTitle: TextEditingController(),
                details: DetailsFormModel(
                  price: TextEditingController(),
                  stock: TextEditingController(),
                  sku: TextEditingController(),
                  barcode: TextEditingController(),
                ),
              ),
            ],
          ),
        );
      }
    });
  }

  final PageController pageController = PageController();

  Rxn<ProductModel> argsProduct = Rxn();
  RxBool isEdit = false.obs;
  RxBool isLoading = false.obs;

  TextEditingController nameController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController descController = TextEditingController();

  RxList<ProductVariantFormModel> productVariants = <ProductVariantFormModel>[].obs;

  final GlobalKey<FormState> form1Key = GlobalKey<FormState>();
  final GlobalKey<FormState> form2Key = GlobalKey<FormState>();
  final GlobalKey<FormState> form3Key = GlobalKey<FormState>();
  Rx<AutovalidateMode> form1AutoValidateMode = AutovalidateMode.disabled.obs;
  Rx<AutovalidateMode> form2AutoValidateMode = AutovalidateMode.disabled.obs;
  Rx<AutovalidateMode> form3AutoValidateMode = AutovalidateMode.disabled.obs;

  /// FILL EDIT DETAILS
  Future<void> fillEditForm() async {
    nameController.text = argsProduct.value?.name ?? "";
    categoryController.text = argsProduct.value?.category ?? "";
    descController.text = argsProduct.value?.description ?? "";

    if (argsProduct.value?.variants?.isNotEmpty ?? false) {
      argsProduct.value?.variants?.forEach((element) {
        final variant = ProductVariantFormModel(
          title: TextEditingController(text: element.optionTitle ?? ""),
          types: [],
        );

        element.variantTypes?.forEach((subElement) {
          variant.title = TextEditingController(text: subElement.valueTitle ?? "");

          variant.types.add(
            VariantTypeFormModel(
              valueTitle: TextEditingController(text: subElement.valueTitle ?? ""),
              details: DetailsFormModel(
                price: TextEditingController(text: subElement.details?.price ?? ""),
                stock: TextEditingController(text: subElement.details?.stock ?? ""),
                sku: TextEditingController(text: subElement.details?.sku ?? ""),
                barcode: TextEditingController(text: subElement.details?.barcode ?? ""),
              ),
            ),
          );
        });

        productVariants.add(variant);
      });
    }
  }

  /// SET AUTO VALIDATE MODE
  void setAutoValidateMode(AutovalidateMode mode, int index) {
    if (index == 2) {
      form2AutoValidateMode.value = mode;
    } else if (index == 3) {
      form3AutoValidateMode.value = mode;
    } else {
      form1AutoValidateMode.value = mode;
    }
  }

  /// REDIRECT TO NEXT
  void redirectToNext() {
    pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
  }

  /// REDIRECT TO BACK
  void redirectToBack() {
    pageController.previousPage(duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
  }

  /// OPTION
  void onAddOption() {
    productVariants.add(
      ProductVariantFormModel(
        title: TextEditingController(),
        types: [
          VariantTypeFormModel(
            valueTitle: TextEditingController(),
            details: DetailsFormModel(
              price: TextEditingController(),
              stock: TextEditingController(),
              sku: TextEditingController(),
              barcode: TextEditingController(),
            ),
          ),
        ],
      ),
    );

    update();
  }

  void onDeleteOption(int index) {
    productVariants.removeAt(index);
    update();
  }

  /// VALUE
  void onAddValue(int index) {
    productVariants[index].types.add(
      VariantTypeFormModel(
        valueTitle: TextEditingController(),
        details: DetailsFormModel(
          price: TextEditingController(),
          stock: TextEditingController(),
          sku: TextEditingController(),
          barcode: TextEditingController(),
        ),
      ),
    );

    update();
  }

  void onDeleteValue(int index, int subIndex) {
    productVariants[index].types.removeAt(subIndex);

    update();
  }

  /// FIRST NEXT
  void onFirstNextTap() {
    if (form1Key.currentState?.validate() ?? false) {
      form1Key.currentState?.save();

      redirectToNext();
    } else {
      setAutoValidateMode(AutovalidateMode.always, 1);
    }
  }

  /// SECOND NEXT
  void onSecondNextTap() {
    if (form2Key.currentState?.validate() ?? false) {
      form2Key.currentState?.save();

      redirectToNext();
    } else {
      setAutoValidateMode(AutovalidateMode.always, 2);
    }
  }

  /// CONTINUE / UPDATE
  Future<void> onContinueTap() async {
    if (form3Key.currentState?.validate() ?? false) {
      form3Key.currentState?.save();

      try {
        isLoading.value = true;
        update();

        ProductModel product = ProductModel();

        product.name = nameController.text.trim();
        product.category = categoryController.text.trim();
        product.description = descController.text.trim();
        product.variants = [];

        for (var element in productVariants) {
          VariantModel variant = VariantModel(optionTitle: element.title.text.trim(), variantTypes: []);

          for (var subElement in element.types) {
            VariantTypeModel typeModel = VariantTypeModel(
              valueTitle: subElement.valueTitle.text.trim(),
              details: DetailsModel(
                price: subElement.details.price.text.trim(),
                stock: subElement.details.stock.text.trim(),
                sku: subElement.details.sku.text.trim(),
                barcode: subElement.details.barcode.text.trim(),
              ),
            );

            variant.variantTypes?.add(typeModel);
          }

          product.variants?.add(variant);
        }

        product.id = isEdit.isTrue ? argsProduct.value?.id : "${DateTime.now().millisecondsSinceEpoch}";

        if (isEdit.isTrue) {
          await ProductsRepo.editProduct(product);
        } else {
          await ProductsRepo.addProduct(product);
        }

        Navigation.pop(data: {"success": true});
      } finally {
        isLoading.value = false;
        update();
      }
    } else {
      setAutoValidateMode(AutovalidateMode.always, 3);
    }
  }
}
