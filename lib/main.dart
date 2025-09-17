import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp()); // 🔹 Hàm main: khởi chạy ứng dụng Flutter
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // 🔹 Ẩn banner "Debug" ở góc phải
      title: 'App Navigation 1',
      theme: ThemeData(primarySwatch: Colors.blue), // 🔹 Theme mặc định
      // 🔹 Màn hình đầu tiên khi mở app (Splash)
      initialRoute: '/splash',

      // 🔹 Đăng ký các route điều hướng (tên route → màn hình)
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}
