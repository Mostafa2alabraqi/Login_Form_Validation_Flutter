import 'package:flutter/material.dart';
import 'package:login_app_flutter/constants.dart';
import 'package:login_app_flutter/helper/show_snack_bar.dart';
import 'package:login_app_flutter/helper/validation.dart';
import 'package:login_app_flutter/pages/users_page.dart';
import 'package:login_app_flutter/widgets/custom_button.dart';
import 'package:login_app_flutter/widgets/custom_checkbox.dart';
import 'package:login_app_flutter/widgets/custom_textfiled.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  static String id = "login_page";

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool isChecked = false;

  void setStateLogin(){

    setState(() {
      
    });
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushNamed(context, UsersPage.id);
      showSnackBar(context,"تم تسجيل الدخول بنجاح");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [kPrimaryColor1, kPrimaryColor2],
          ),
        ),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Image.asset(logoPath, width: 120, height: 64),
                  ),
                  Text(
                    'رحّال اليمن',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff7A3AE6),
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Text(
                    'تسجيل الدخول ',
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '.قم بتسجيل الدخول إلى حسابك للبدء',
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),

              Container(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: CustomTextFormFiled(
                  controller: _emailController,
                  validator: (value) {
                    Validation validation = Validation();
                    return validation.validateEmail(value);
                  },
                  hintText: 'ادخل بريدك الالكتروني',
                  labelText: 'البريد الالكتروني',
                  keyboardType: TextInputType.emailAddress,
                  onChanged: (data) {},
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: CustomTextFormFiled(
                  controller: _passwordController,
                  validator: (value) {
                    Validation validation = Validation();
                    return validation.validatePassword(value);
                  },
                  hintText: 'ادخل كلمة المرور',
                  labelText: 'كلمة المرور',
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: true,
                  onChanged: (data) {},
                ),
              ),
              Row(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'هل نسيت كلمة المرور؟',
                        style: TextStyle(fontSize: 14, color: kSecondaryColor),
                      ),
                    ],
                  ),
                  Spacer(flex: 1),
                  Text('تذكرني', style: TextStyle(fontSize: 14)),
                  CustomCheckbox(value: isChecked, onChanged: (bool? value) {
                setState(() {
                  isChecked = value ?? false; // تحديث الحالة
                });
              },),
                ],
              ),
              SizedBox(height: 40),
              CustomButton(
                text: 'تسجيل الدخول',
                onTap: () {
                  _login();
                },
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      ' إنشاء حساب',
                      style: TextStyle(fontSize: 16, color: kSecondaryColor),
                    ),
                  ),
                  Text('  ليس لديك حساب؟', style: TextStyle(fontSize: 14)),
                ],
              ),
              SizedBox(height: 180),
            ],
          ),
        ),
      ),
    );
  }
}
