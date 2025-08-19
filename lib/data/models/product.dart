import 'dart:convert';

import 'package:flutter/cupertino.dart';

ProductModel productFromJson(String str) => ProductModel.fromJson(json.decode(str));

String productToJson(ProductModel data) => json.encode(data.toJson());

class ProductModel {
  String? id;
  String? name;
  String? category;
  String? description;
  List<VariantModel>? variants;

  ProductModel({this.id, this.name, this.category, this.description, this.variants});

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json["id"],
    name: json["name"],
    category: json["category"],
    description: json["description"],
    variants: json["variants"] == null
        ? []
        : List<VariantModel>.from(json["variants"]!.map((x) => VariantModel.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "category": category,
    "description": description,
    "variants": variants == null ? [] : List<dynamic>.from(variants!.map((x) => x.toJson())),
  };
}

class VariantModel {
  String? optionTitle;
  List<VariantTypeModel>? variantTypes;

  VariantModel({this.optionTitle, this.variantTypes});

  factory VariantModel.fromJson(Map<String, dynamic> json) => VariantModel(
    optionTitle: json["option_title"],
    variantTypes: json["variant_types"] == null
        ? []
        : List<VariantTypeModel>.from(json["variant_types"]!.map((x) => VariantTypeModel.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "option_title": optionTitle,
    "variant_types": variantTypes == null ? [] : List<dynamic>.from(variantTypes!.map((x) => x.toJson())),
  };
}

class VariantTypeModel {
  String? valueTitle;
  DetailsModel? details;

  VariantTypeModel({this.valueTitle, this.details});

  factory VariantTypeModel.fromJson(Map<String, dynamic> json) => VariantTypeModel(
    valueTitle: json["value_title"],
    details: json["details"] == null ? null : DetailsModel.fromJson(json["details"]),
  );

  Map<String, dynamic> toJson() => {"value_title": valueTitle, "details": details?.toJson()};
}

class DetailsModel {
  String? price;
  String? stock;
  String? sku;
  String? barcode;

  DetailsModel({this.price, this.stock, this.sku, this.barcode});

  factory DetailsModel.fromJson(Map<String, dynamic> json) =>
      DetailsModel(price: json["price"], stock: json["stock"], sku: json["sku"], barcode: json["barcode"]);

  Map<String, dynamic> toJson() => {"price": price, "stock": stock, "sku": sku, "barcode": barcode};
}

///
class ProductVariantFormModel {
  TextEditingController title;
  List<VariantTypeFormModel> types;

  ProductVariantFormModel({required this.title, required this.types});
}

class VariantTypeFormModel {
  TextEditingController valueTitle;
  DetailsFormModel details;

  VariantTypeFormModel({required this.valueTitle, required this.details});
}

class DetailsFormModel {
  TextEditingController price;
  TextEditingController stock;
  TextEditingController sku;
  TextEditingController barcode;

  DetailsFormModel({required this.price, required this.stock, required this.sku, required this.barcode});
}
