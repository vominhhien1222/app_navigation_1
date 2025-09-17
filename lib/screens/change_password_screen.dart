import 'package:flutter/material.dart';

// 🔹 ChangePasswordScreen: skeleton đổi mật khẩu
//  - Back → về Home
class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Change Password"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacementNamed(context, "/home"); // về Home
          },
        ),
      ),
      body: const Center(child: Text("Change Password Screen (skeleton)")),
    );
  }
}
