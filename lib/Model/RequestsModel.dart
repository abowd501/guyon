import 'package:meta/meta.dart';
import 'dart:convert';

class RequestsModel {
  final int id;
  final String image;
  final String description;
  final DateTime updatedAt;
  final DateTime createdAt;
  final int userId;

  RequestsModel({
    required this.id,
    required this.image,
    required this.description,
    required this.updatedAt,
    required this.createdAt,
    required this.userId,
  });

  factory RequestsModel.fromRawJson(String str) => RequestsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory RequestsModel.fromJson(Map<String, dynamic> json) => RequestsModel(
    id: json["id"],
    image: json["image"],
    description: json["description"],
    updatedAt: DateTime.parse(json["updated_at"]),
    createdAt: DateTime.parse(json["created_at"]),
    userId: json["user_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "image": image,
    "description": description,
    "updated_at": updatedAt.toIso8601String(),
    "created_at": createdAt.toIso8601String(),
    "user_id": userId,
  };
}
