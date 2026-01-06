import 'package:meta/meta.dart';
import 'dart:convert';

class NotificationModel {
  final String notificationId;
  final String note;
  final DateTime time;
  final String accountId;

  NotificationModel({
    required this.notificationId,
    required this.note,
    required this.time,
    required this.accountId,
  });

  factory NotificationModel.fromRawJson(String str) => NotificationModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NotificationModel.fromJson(Map<String, dynamic> json) => NotificationModel(
    notificationId: json["Notification_Id"],
    note: json["Note"],
    time: DateTime.parse(json["Time"]),
    accountId: json["Account_Id"],
  );

  Map<String, dynamic> toJson() => {
    "Notification_Id": notificationId,
    "Note": note,
    "Time": "${time.year.toString().padLeft(4, '0')}-${time.month.toString().padLeft(2, '0')}-${time.day.toString().padLeft(2, '0')}",
    "Account_Id": accountId,
  };
}
