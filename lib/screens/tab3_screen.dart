import 'package:flutter/material.dart';

// 🔹 Tab 3: ví dụ có thể là trang thông tin cá nhân (Profile)
class Tab3Screen extends StatelessWidget {
  const Tab3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "Tab 3 Screen", // 🔹 Placeholder text
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
