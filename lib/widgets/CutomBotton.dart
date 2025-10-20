import 'package:flutter/material.dart';
import 'package:scholer_chat/constans/constants.dart';

// ignore: must_be_immutable
class CutomBotton extends StatelessWidget {
  CutomBotton({super.key, required this.text, this.onTap});
  String text;
  VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        child: Center(
          child: Text(text, style: TextStyle(color: KprimaryColor)),
        ),
      ),
    );
  }
}
