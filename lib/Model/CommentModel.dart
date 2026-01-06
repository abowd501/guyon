import 'package:guyon/Model/ProductsModel.dart';
import 'package:guyon/Model/UsersModel.dart';
import 'package:meta/meta.dart';
import 'dart:convert';

class CommentModel {
  final int id;
  final int userId;
  final int productId;
  final String content;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final UsersModel? user;

  CommentModel({
    required this.id,
    required this.userId,
    required this.productId,
    required this.content,
    this.createdAt,
    this.updatedAt,
    this.user
  });

  factory CommentModel.fromRawJson(String str) => CommentModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CommentModel.fromJson(Map<String, dynamic> json) => CommentModel(
    id: json["id"],
    userId: json["user_id"],
    productId: json["product_id"],
    content: json["content"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    user: UsersModel.fromJson(json['user']),

  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "product_id": productId,
    "content": content,

  };
}
