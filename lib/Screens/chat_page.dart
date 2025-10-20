// ignore_for_file: avoid_print, must_be_immutable, invalid_return_type_for_catch_error
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:scholer_chat/constans/constants.dart';
import 'package:scholer_chat/models/messageModel.dart';
import 'package:scholer_chat/widgets/customChatBuble.dart';

class ChatPage extends StatelessWidget {
  ChatPage({super.key});
  static String id = 'ChatPage';

  final ScrollController scrollController = ScrollController();
  final TextEditingController controller = TextEditingController();
  final CollectionReference messages = FirebaseFirestore.instance.collection(
    MessageCollections,
  );

  @override
  Widget build(BuildContext context) {
    var email = ModalRoute.of(context)!.settings.arguments;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/scholar.png', height: 50),
            const Text(
              'Scholer Chat',
              style: TextStyle(
                fontFamily: 'Pacifico',
                color: Colors.white,
                fontSize: 32,
              ),
            ),
          ],
        ),
        centerTitle: true,
        backgroundColor: KprimaryColor,
        automaticallyImplyLeading: false,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: messages.orderBy('time', descending: true).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            List<MessageModel> messageList = snapshot.data!.docs
                .map((doc) => MessageModel.fromJson(doc))
                .toList();

            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    reverse: true,
                    //  padding: const EdgeInsets.only(bottom: 20),
                    controller: scrollController,
                    itemCount: messageList.length,
                    itemBuilder: (context, index) {
                      return messageList[index].id == email
                          ? customChatBuble(message: messageList[index])
                          : customChatBubleToFriend(
                              message: messageList[index],
                            );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: TextField(
                    controller: controller,
                    onSubmitted: (value) {
                      if (controller.text.trim().isNotEmpty) {
                        messages.add({
                          'message': controller.text,
                          'time': DateTime.now(),
                          'id': email,
                        });
                        controller.clear();
                        scrollController.animateTo(
                          0,
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeOut,
                        );
                      }
                    },
                    decoration: InputDecoration(
                      hintText: 'Send message',
                      suffixIcon: Icon(Icons.send, color: KprimaryColor),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: KprimaryColor),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: KprimaryColor),
                      ),
                    ),
                  ),
                ),
              ],
            );
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
