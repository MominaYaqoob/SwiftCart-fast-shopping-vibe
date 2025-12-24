import 'dart:convert';
import 'Products.dart';

MobileModel mobileModelFromJson(String str) =>
    MobileModel.fromJson(json.decode(str));

String mobileModelToJson(MobileModel data) => json.encode(data.toJson());

class MobileModel {
  List<Products> products;
  num total;
  num skip;
  num limit;

  MobileModel({
    required this.products,
    required this.total,
    required this.skip,
    required this.limit,
  });

  factory MobileModel.fromJson(Map<String, dynamic> json) {
    return MobileModel(
      products: List<Products>.from(
          json["products"].map((x) => Products.fromJson(x))),
      total: json["total"],
      skip: json["skip"],
      limit: json["limit"],
    );
  }

  Map<String, dynamic> toJson() => {
    "products": List<dynamic>.from(products.map((x) => x.toJson())),
    "total": total,
    "skip": skip,
    "limit": limit,
  };
}
