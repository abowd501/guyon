import 'package:meta/meta.dart';
import 'dart:convert';

import 'FollowersModel.dart';

class UsersModel {
  final int id;
  final String name;
  final String storeName;
  final String email;
  final String phone;
  final String country;
  final String governorate;
  final String city;
  final String? image;
  final dynamic? emailVerifiedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? followers;
  final int? followed;
  final int? products;
  final bool? isfollowed;
  final String? password;


  UsersModel({
    required this.id,
    required this.name,
    required this.storeName,
    required this.email,
    required this.phone,
    required this.country,
    required this.governorate,
    required this.city,
    this.image,
    this.emailVerifiedAt,
    this.createdAt,
    this.updatedAt,
    this.followers,
    this.followed,
    this.products,
    this.isfollowed,
    this.password
  });

  factory UsersModel.fromRawJson(String str) => UsersModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UsersModel.fromJson(Map<String, dynamic> json) => UsersModel(
    id: json["id"],
    name: json["name"],
    storeName: json["store_name"],
    email: json["email"],
    phone: json["phone"].toString(),
    country: json["country"],
    governorate: json["governorate"],
    city: json["city"],
    image: json["image"],
    emailVerifiedAt: json["email_verified_at"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    followers:json["followers_count"]??0,
    followed:json["following_count"]??0,
    products:json["products_count"]??0,
    isfollowed: json["isfollowed"]??false
  );

  Map<String, String> toJson() => {
    "id": id.toString(),
    "name": name,
    "store_name": storeName,
    "email": email,
    "phone": phone.toString(),
    "country": country,
    "governorate": governorate,
    "city": city,
   // "password": password,
   // "email_verified_at": emailVerifiedAt,
    //"created_at": createdAt?.toIso8601String(),
   // "updated_at": updatedAt?.toIso8601String(),
  };
}