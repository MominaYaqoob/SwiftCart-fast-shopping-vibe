import 'dart:convert';
import 'Products.dart';

Phone phoneFromJson(String str) => Phone.fromJson(json.decode(str));

class Phone {
  final List<Products> products;
  final int total;
  final int skip;
  final int limit;

  Phone({
    required this.products,
    required this.total,
    required this.skip,
    required this.limit,
  });

  factory Phone.fromJson(Map<String, dynamic> json) => Phone(
    products: List<Products>.from(
        json["products"].map((x) => Products.fromJson(x))),
    total: json["total"],
    skip: json["skip"],
    limit: json["limit"],
  );
}
