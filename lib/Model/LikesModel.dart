import 'package:guyon/Model/ProductsModel.dart';
import 'package:meta/meta.dart';
import 'dart:convert';

class LikesModel {
  final int id;
  final int userId;
  final int productId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<ProductsModel>? product;

  LikesModel({
    required this.id,
    required this.userId,
    required this.productId,
    this.createdAt,
    this.updatedAt,
    this.product
  });

  factory LikesModel.fromRawJson(String str) => LikesModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LikesModel.fromJson(Map<String, dynamic> json) => LikesModel(
    id: json["id"],
    userId: json["user_id"],
    productId: json["product_id"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    product: List<ProductsModel>.from(json["product"].map((e) =>ProductsModel.fromJson(e))) ,

  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "product_id": productId,

  };
}
