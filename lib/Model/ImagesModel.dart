import 'dart:convert';

class ImagesModel {
  final int id;
  final int productId;
  final String image;
  final DateTime createdAt;
  final DateTime updatedAt;


  ImagesModel({
    required this.id,
    required this.productId,
    required this.image,
    required this.createdAt,
    required this.updatedAt,

  });

  factory ImagesModel.fromRawJson(String str) => ImagesModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ImagesModel.fromJson(Map<String, dynamic> json) => ImagesModel(
    id: json["id"],
    productId: json["product_id"],
    image: json["image"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),

  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "product_id": productId,
    "image": image,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),

  };
}