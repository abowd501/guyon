
import 'dart:convert';

class GroupsModel {
   final int id;
   final String nameGroup;
   final dynamic? createdAt;
   final dynamic? updatedAt;

  GroupsModel({
    required this.id,
    required this.nameGroup,
     this.createdAt,
     this.updatedAt,
  });

  factory GroupsModel.fromRawJson(String str) => GroupsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GroupsModel.fromJson(Map<String, dynamic> json) => GroupsModel(
    id: json["id"],
    nameGroup: json["name_group"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name_group": nameGroup,
  };
}