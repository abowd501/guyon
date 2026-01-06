import 'package:meta/meta.dart';
import 'dart:convert';

class FollowersModel {
  final String id;
  final String? followerId;
  final String followedId;
  final DateTime? created_at;

  FollowersModel({
    required this.id,
    this.followerId,
    required this.followedId,
    this.created_at,
  });

  factory FollowersModel.fromRawJson(String str) => FollowersModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FollowersModel.fromJson(Map<String, dynamic> json) => FollowersModel(
    id: json["id"],
    followerId: json["follow_id"],
    followedId: json["following_id"],
    created_at: DateTime.parse(json["created_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id.toString(),
    "follower_id": followerId.toString(),
    "followed_id": followedId.toString(),
  };
}
