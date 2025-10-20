// ignore_for_file: must_be_immutable, unused_local_variable

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:scholer_chat/Screens/Register.dart';
import 'package:scholer_chat/Screens/chat_page.dart';
import 'package:scholer_chat/constans/constants.dart';
import 'package:scholer_chat/helper/showSnackBar.dart';
import 'package:scholer_chat/widgets/CutomBotton.dart';
import 'package:scholer_chat/widgets/customTextField.dart';

class Login extends StatefulWidget {
  Login({super.key});
  static String id = 'Login';
  @override
  State<Login> createState() => _LoginState();
}

String? email;
String? password;

class _LoginState extends State<Login> {
  GlobalKey<FormState> formKey = GlobalKey();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: KprimaryColor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 50),
                  Image.asset('assets/images/scholar.png'),
                  const Text(
                    'Scholer Chat',
                    style: TextStyle(
                      fontFamily: 'Pacifico',
                      color: Colors.white,
                      fontSize: 32,
                    ),
                  ),
                  const SizedBox(height: 80),
                  const Row(
                    children: [
                      Text(
                        'LOGIN',
                        style: TextStyle(color: Colors.white, fontSize: 32),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Customtextfield(
                    hint: 'Email',
                    onChanged: (p0) {
                      email = p0;
                    },
                  ),
                  const SizedBox(height: 10),
                  Customtextfield(
                    hint: 'Password',
                    onChanged: (p0) {
                      password = p0;
                    },
                  ),
                  const SizedBox(height: 20),
                  CutomBotton(
                    text: 'LOGIN',
                    onTap: () async {
                      if (formKey.currentState!.validate()) {
                        isLoading = true;
                        setState(() {});
                        try {
                          await logInUser(context);
                          Navigator.of(
                            context,
                          ).pushNamed(ChatPage.id, arguments: email);
                        } on FirebaseAuthException catch (e) {
                          if (e.code == 'user-not-found') {
                            ShowSnackBar(
                              context: context,
                              message: 'No user found for that email.',
                            );
                          } else if (e.code == 'wrong-password') {
                            ShowSnackBar(
                              context: context,
                              message: 'Wrong password provided for that user.',
                            );
                          }
                        } catch (e) {
                          print(e);
                          ShowSnackBar(context: context, message: e.toString());
                        }
                        isLoading = false;
                        setState(() {});
                      }
                    },
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Don\'t have an account ?',
                        style: TextStyle(
                          fontFamily: 'Pacifico',
                          color: Colors.white,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.of(context).pushNamed(
                          Register.id,
                          arguments: email,
                        ), // ✅ هنا التعديل
                        child: const Text(
                          '  Register',
                          style: TextStyle(
                            fontFamily: 'Pacifico',
                            color: Color(0XffC7EDE6),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 100), // بدل Spacer(flex: 3)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> logInUser(BuildContext context) async {
  var auth = FirebaseAuth.instance;
  UserCredential userCredential = await auth.signInWithEmailAndPassword(
    email: email!,
    password: password!,
  );
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text('Success')));
}
