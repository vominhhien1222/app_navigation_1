import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// 🔹 LoginScreen: Màn hình đăng nhập pastel style
//  - Có form nhập email + mật khẩu
//  - Nếu mật khẩu = 123456 thì login thành công
//  - Đăng nhập thành công → lưu SharedPreferences và chuyển sang Home
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controllers để quản lý dữ liệu nhập từ TextField
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Key cho Form → dùng để validate
  final _formKey = GlobalKey<FormState>();

  // 🔹 Hàm xử lý đăng nhập
  Future<void> _login(BuildContext context) async {
    // Nếu form chưa hợp lệ → dừng
    if (!_formKey.currentState!.validate()) return;

    final password = _passwordController.text.trim();

    if (password == "123456") {
      // ✅ Đăng nhập thành công → lưu trạng thái login
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool("isLogin", true);

      // Điều hướng sang Home, thay thế màn hình Login
      Navigator.pushReplacementNamed(context, "/home");
    } else {
      // ❌ Sai mật khẩu → hiển thị snackbar lỗi (pastel style)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.pink.shade200, // đổi màu hồng nhạt
          content: const Text("Sai mật khẩu!"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ================== NỀN ==================
      body: Container(
        // 🌸 Nền gradient pastel (hồng → xanh mint)
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFDEE9), Color(0xFFB5FFFC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        // ================== NỘI DUNG ==================
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // --- Logo (icon khóa) ---
                Icon(Icons.lock, size: 80, color: Colors.pink.shade300),
                const SizedBox(height: 20),

                // --- Tiêu đề chào mừng ---
                Text(
                  "Welcome Back",
                  style: TextStyle(
                    color: Colors.pink.shade700,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),

                // --- Card trắng chứa form ---
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 6, // đổ bóng
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Form(
                      key: _formKey, // gắn key cho form để validate
                      child: Column(
                        children: [
                          // ================== INPUT EMAIL ==================
                          TextFormField(
                            controller: _emailController,
                            decoration: InputDecoration(
                              prefixIcon: Icon(
                                Icons.email,
                                color: Colors.pink.shade400,
                              ), // icon màu pastel
                              labelText: "Email",
                              border: const OutlineInputBorder(),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Vui lòng nhập email";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),

                          // ================== INPUT PASSWORD ==================
                          TextFormField(
                            controller: _passwordController,
                            obscureText: true, // ẩn password
                            decoration: InputDecoration(
                              prefixIcon: Icon(
                                Icons.lock,
                                color: Colors.pink.shade400,
                              ), // icon màu pastel
                              labelText: "Mật khẩu",
                              border: const OutlineInputBorder(),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Vui lòng nhập mật khẩu";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 24),

                          // ================== NÚT ĐĂNG NHẬP ==================
                          SizedBox(
                            width: double.infinity, // full width
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.pink.shade300, // pastel
                                foregroundColor: Colors.white, // chữ trắng
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 4, // đổ bóng nhẹ
                              ),
                              onPressed: () => _login(context), // gọi hàm login
                              child: const Text(
                                "Đăng nhập",
                                style: TextStyle(fontSize: 18),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
