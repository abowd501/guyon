import 'package:get/get.dart';
import 'package:guyon/Model/GroupsModel.dart';
import 'package:guyon/Model/ImagesModel.dart';
import 'package:guyon/Model/LikesModel.dart';
import 'package:guyon/Model/UsersModel.dart';
import 'package:meta/meta.dart';
import 'dart:convert';

class ProductsModel {
  final int id;
  final int? userId;
  final String group;
  final String name;
  final String currency;
  final String price;
  final String description;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<ImagesModel>? image;
  final UsersModel? user;
  late final bool? likes;
  late final bool? isfollowed;

  ProductsModel({
    required this.id,
    this.userId,
    required this.group,
    required this.name,
    required this.currency,
    required this.price,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
     this.image,
     this.user,
     this.likes,
     this.isfollowed,
  });

  factory ProductsModel.fromRawJson(dynamic str) => ProductsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());


  factory ProductsModel.fromJson(Map<dynamic, dynamic> json) => ProductsModel(
    id: json["id"],
    userId: json["user_id"],
    group: json["group"],
    name: json["name"],
    currency: json["currency"],
    price: json["price"],
    description: json["description"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    image: List<ImagesModel>.from(json["image"].map((x) => ImagesModel.fromJson(x))),
    user:json["user"]==null?null:UsersModel.fromJson(json["user"]),
    likes: json["liked"]??false ,
    isfollowed: json["isfollowed"]??false ,
  );

  Map<String, String> toJson() => {
    "id": id.toString(),
    "user_id": userId.toString(),
    "group": group.toString(),
    "name": name,
    "currency": currency,
    "price": price,
    "description": description,
  };
}








