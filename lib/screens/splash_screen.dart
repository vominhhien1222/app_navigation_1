import 'dart:async';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();

    // 🔹 Fade animation cho logo
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _controller.forward();

    // 🔹 Điều hướng sang Login sau 3 giây
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, "/login");
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ================== Nền pattern cute ==================
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFFFDEE9),
                  Color(0xFFB5FFFC),
                ], // pastel hồng → xanh
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Lặp lại icon cute làm pattern
          Positioned.fill(
            child: Opacity(
              opacity: 0.15, // mờ nhẹ để không lấn át logo
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 6, // số icon theo chiều ngang
                ),
                itemBuilder: (context, index) {
                  // Danh sách icon cute
                  final icons = [
                    Icons.favorite,
                    Icons.star,
                    Icons.cake,
                    Icons.pets,
                    Icons.emoji_emotions,
                  ];
                  return Center(
                    child: Icon(
                      icons[index % icons.length],
                      color: Colors.pink.shade200,
                      size: 24,
                    ),
                  );
                },
                itemCount: 60, // số icon hiển thị
              ),
            ),
          ),

          // ================== Logo & Text trung tâm ==================
          Center(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 🔹 Logo chính (có thể thay bằng logo app/T1)
                  const Icon(Icons.favorite, size: 100, color: Colors.pink),

                  const SizedBox(height: 20),

                  const Text(
                    "HEHEHE app",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const CircularProgressIndicator(
                    color: Colors.pinkAccent,
                    strokeWidth: 3,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
