import 'package:flutter/material.dart';

// 🔹 NotificationScreen: skeleton thông báo
//  - Back → về Home
class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notification"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacementNamed(context, "/home"); // về Home
          },
        ),
      ),
      body: const Center(child: Text("Notification Screen (skeleton)")),
    );
  }
}
