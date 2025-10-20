// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel {
  String message;
  DateTime time;
  String id;
  MessageModel({required this.message, required this.time, required this.id});

  factory MessageModel.fromJson(json) {
    return MessageModel(
      id: json['id'],
      message: json['message'],
      time: (json['time'] as Timestamp).toDate(),
    );
  }
}
