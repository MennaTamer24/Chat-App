// ignore_for_file: avoid_print, unused_local_variable, use_build_context_synchronously

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:scholer_chat/Screens/LogIn.dart';
import 'package:scholer_chat/Screens/chat_page.dart';
import 'package:scholer_chat/constans/constants.dart';
import 'package:scholer_chat/helper/showSnackBar.dart';
import 'package:scholer_chat/widgets/CutomBotton.dart';
import 'package:scholer_chat/widgets/customTextField.dart';

// ignore: must_be_immutable
class Register extends StatefulWidget {
  Register({super.key});
  static String id = 'Register';
  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  String? email;

  String? password;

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
                  SizedBox(height: 50),
                  Image.asset('assets/images/scholar.png'),
                  Text(
                    'Scholer Chat',
                    style: TextStyle(
                      fontFamily: 'Pacifico',
                      color: Colors.white,
                      fontSize: 32,
                    ),
                  ),
                  SizedBox(height: 60),
                  Row(
                    children: [
                      Text(
                        'REGISTER',
                        style: TextStyle(color: Colors.white, fontSize: 32),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Customtextfield(
                    hint: 'Email',
                    onChanged: (data) {
                      email = data;
                    },
                  ),
                  SizedBox(height: 10),
                  Customtextfield(
                    hint: 'Password',
                    onChanged: (data) {
                      password = data;
                    },
                  ),
                  SizedBox(height: 20),
                  CutomBotton(
                    text: 'REGISTER',
                    onTap: () async {
                      if (formKey.currentState!.validate()) {
                        isLoading = true;
                        setState(() {});
                        try {
                          await registerUser(context);
                          Navigator.of(
                            context,
                          ).pushNamed(ChatPage.id, arguments: email);
                        } on FirebaseAuthException catch (e) {
                          if (e.code == 'weak-password') {
                            ShowSnackBar(
                              context: context,
                              message: 'The password provided is too weak.',
                            );
                          } else if (e.code == 'email-already-in-use') {
                            ShowSnackBar(
                              context: context,
                              message:
                                  'The account already exists for that email.',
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
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'already have an account ?',
                        style: TextStyle(
                          fontFamily: 'Pacifico',
                          color: Colors.white,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.of(context).pushNamed(Login.id),
                        child: Text(
                          '  Login',
                          style: TextStyle(
                            fontFamily: 'Pacifico',
                            color: Color(0XffC7EDE6),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> registerUser(BuildContext context) async {
    var auth = FirebaseAuth.instance;
    UserCredential userCredential = await auth.createUserWithEmailAndPassword(
      email: email!,
      password: password!,
    );
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Success')));
  }
}
