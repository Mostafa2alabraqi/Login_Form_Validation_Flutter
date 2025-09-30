import 'package:flutter/material.dart';
import 'package:login_app_flutter/helper/validation.dart';

class UsersPage extends StatefulWidget {
  const UsersPage({super.key});

  static String id = "users_page";

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  List<Map<String, String>> users = [];

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  void _addOrEditUser({int? index}) {
    if (index != null) {
      _nameController.text = users[index]["name"]!;
      _emailController.text = users[index]["email"]!;
    } else {
      _nameController.clear();
      _emailController.clear();
    }

    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: Text(index == null ? "إضافة مستخدم" : "تعديل مستخدم"),
            content: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(labelText: "الاسم"),
                    validator: (value) {
                      Validation validation = Validation();
                      return validation.validateName(value);
                    },
                  ),
                  TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(labelText: "البريد الإلكتروني"),
                    validator: (value) {
                      Validation validation = Validation();
                      return validation.validateEmail(value);
                    },
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("إلغاء"),
              ),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    setState(() {
                      if (index == null) {
                        users.add({
                          "name": _nameController.text,
                          "email": _emailController.text,
                        });
                      } else {
                        users[index] = {
                          "name": _nameController.text,
                          "email": _emailController.text,
                        };
                      }
                    });
                    Navigator.pop(context);
                  }
                },
                child: Text("حفظ"),
              ),
            ],
          ),
    );
  }

  void _deleteUser(int index) {
    setState(() {
      users.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("إدارة المستخدمين"),
        centerTitle: true,
        elevation: 1,
      ),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          return Column(
            children: [
              ListTile(
                title: Text(users[index]["name"]!),
                subtitle: Text(users[index]["email"]!),
                // shape: Border(
                //   bottom: BorderSide(
                //     color: Colors.blueGrey,
                //     width: 1,
                //     strokeAlign: BorderSide.strokeAlignInside,
                //   )
                // ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _addOrEditUser(index: index),
                    ),
                    IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteUser(index),
                    ),
                  ],
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              Container(
                margin: const EdgeInsets.only(left: 60, right: 60), // قصّر الخط
                height: 1,
                color: Colors.blueGrey,
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addOrEditUser(),
        child: Icon(Icons.add),
      ),
    );
  }
}
