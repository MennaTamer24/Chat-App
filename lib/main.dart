import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:scholer_chat/Screens/LogIn.dart';
import 'package:scholer_chat/Screens/Register.dart';
import 'package:scholer_chat/Screens/chat_page.dart';
import 'package:scholer_chat/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ScholerChat());
}

class ScholerChat extends StatelessWidget {
  const ScholerChat({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: 'Login',
      routes: {
        Login.id: (context) => Login(),
        ChatPage.id: (context) => ChatPage(),
        Register.id: (context) => Register(),
      },
    );
  }
}
