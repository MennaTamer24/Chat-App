import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:scholer_chat/constans/constants.dart';
import 'package:scholer_chat/models/messageModel.dart';

class customChatBuble extends StatelessWidget {
  customChatBuble({super.key, required this.message});
  MessageModel message;
  @override
  Widget build(BuildContext context) {
    String formattedTime = DateFormat('hh:mm a').format(message.time);
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: EdgeInsets.all(16),
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: KprimaryColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32),
            topRight: Radius.circular(32),
            bottomRight: Radius.circular(32),
          ),
        ),

        child: Column(
          children: [
            Text(
              message.message,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
            const SizedBox(height: 4),
            Text(
              textAlign: TextAlign.left,
              formattedTime,
              style: TextStyle(color: Colors.white70, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}

class customChatBubleToFriend extends StatelessWidget {
  customChatBubleToFriend({super.key, required this.message});
  MessageModel message;
  @override
  Widget build(BuildContext context) {
    String formattedTime = DateFormat('hh:mm a').format(message.time);
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: EdgeInsets.all(16),
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 40, 114, 175),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32),
            topRight: Radius.circular(32),
            bottomLeft: Radius.circular(32),
          ),
        ),

        child: Column(
          children: [
            Text(
              message.message,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
            const SizedBox(height: 4),
            Text(
              textAlign: TextAlign.left,
              formattedTime,
              style: TextStyle(color: Colors.white70, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}
