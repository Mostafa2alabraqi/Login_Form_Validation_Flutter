import 'package:flutter/material.dart';
import 'package:login_app_flutter/pages/login_page.dart';
import 'package:login_app_flutter/pages/users_page.dart';

void main() {
  runApp( UserManagementApp());
}

class UserManagementApp extends StatelessWidget {
   UserManagementApp({super.key});

  final theme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor:  Color(0xFF40207F),
      brightness: Brightness.dark,
    ),
    useMaterial3: true,
    fontFamily: 'Cairo',
  );


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: theme,
      debugShowCheckedModeBanner: false,
      routes: {
        LoginPage.id:(context)=> LoginPage(),
        UsersPage.id:(context)=> UsersPage()
      },
      initialRoute: LoginPage.id,
      home: LoginPage(),
    );
  }
}