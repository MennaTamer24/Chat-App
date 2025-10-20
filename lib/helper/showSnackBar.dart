import 'package:flutter/material.dart';

void ShowSnackBar({context, required String message}) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
