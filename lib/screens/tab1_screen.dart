import 'package:flutter/material.dart';

// 🔹 Tab 1: có thể dùng làm Dashboard hoặc trang chủ
class Tab1Screen extends StatelessWidget {
  const Tab1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "Tab 1 Screen", // 🔹 Placeholder text
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
