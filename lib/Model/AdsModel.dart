
import 'dart:convert';

class AdsModel {
  final int id;
  final String image;
  final DateTime? createdAt;
  final DateTime? updatedAt;


  AdsModel({
    required this.id,
    required this.image,
     this.createdAt,
     this.updatedAt,

  });

  factory AdsModel.fromRawJson(String str) => AdsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AdsModel.fromJson(Map<String,dynamic> json) => AdsModel(
    id: json["id"],
    image: json["image"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),

  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "image": image,
  };
}
