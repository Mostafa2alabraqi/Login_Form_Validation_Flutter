import 'package:flutter/material.dart';
import 'package:login_app_flutter/constants.dart';

  void showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message,style: TextStyle(color: Colors.white),),
        backgroundColor:  kPrimaryColor1,
      ),
    );
  }