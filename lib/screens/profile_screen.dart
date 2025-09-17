import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// 🔹 Import các màn hình con (skeleton)
import 'edit_profile_screen.dart';
import 'notification_screen.dart';
import 'shipping_address_screen.dart';
import 'change_password_screen.dart';

// 🔹 ProfileScreen: hiển thị thông tin user + menu chức năng
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // 🔹 Hàm logout: xóa trạng thái login trong SharedPreferences rồi về Login
  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("isLogin", false);
    Navigator.pushReplacementNamed(context, "/login"); // quay lại login
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ================== APPBAR ==================
      appBar: AppBar(
        backgroundColor: Colors.pink.shade300, // 🌸 màu pastel hồng
        elevation: 0, // bỏ bóng
        title: const Text("Profile"), // tiêu đề AppBar
        centerTitle: true, // căn giữa chữ "Profile"
        leading: IconButton(
          icon: const Icon(Icons.arrow_back), // icon mũi tên
          onPressed: () {
            Navigator.pop(context); // ⬅️ quay lại HomeScreen
          },
        ),
      ),

      // ================== BODY ==================
      body: Container(
        // 🌸 Nền gradient pastel (đồng bộ với Dashboard)
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFDEE9), Color(0xFFB5FFFC)], // hồng → xanh mint
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // ================== PHẦN 1: CARD THÔNG TIN USER ==================
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 16,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(
                      0.85,
                    ), // nền trắng mờ pastel
                    borderRadius: BorderRadius.circular(20), // bo góc card
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05), // bóng nhẹ
                        blurRadius: 8,
                        offset: const Offset(2, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: const [
                      // Avatar user
                      CircleAvatar(
                        radius: 50,
                        backgroundImage: AssetImage("assets/user.png"),
                      ),
                      SizedBox(height: 12),

                      // Tên user
                      Text(
                        "hehehe", // tên demo
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),

                      // Vai trò (role)
                      Text(
                        "siuuuuu", // role demo
                        style: TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // ================== PHẦN 2: CARD MENU ==================
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(
                        0.8,
                      ), // nền trắng mờ pastel
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(2, 4),
                        ),
                      ],
                    ),
                    child: ListView(
                      children: [
                        // 👉 Menu Edit Profile
                        _buildMenuItem(
                          context,
                          icon: Icons.person,
                          text: "Edit Profile",
                          screen: const EditProfileScreen(),
                        ),

                        // 👉 Menu Notification
                        _buildMenuItem(
                          context,
                          icon: Icons.notifications,
                          text: "Notification",
                          screen: const NotificationScreen(),
                        ),

                        // 👉 Menu Shipping Address
                        _buildMenuItem(
                          context,
                          icon: Icons.location_on,
                          text: "Shipping Address",
                          screen: const ShippingAddressScreen(),
                        ),

                        // 👉 Menu Change Password
                        _buildMenuItem(
                          context,
                          icon: Icons.lock,
                          text: "Change Password",
                          screen: const ChangePasswordScreen(),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // ================== PHẦN 3: NÚT SIGN OUT ==================
                SizedBox(
                  width: double.infinity, // full width
                  child: ElevatedButton.icon(
                    onPressed: () => _logout(context), // gọi hàm logout
                    icon: const Icon(Icons.logout),
                    label: const Text("Sign Out"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink.shade300, // 🌸 pastel hồng
                      foregroundColor: Colors.white, // chữ trắng
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4, // đổ bóng nhẹ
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

  // 🔹 Hàm helper tạo 1 menu item (Card nhỏ pastel có icon + text + arrow)
  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon, // icon của menu
    required String text, // text hiển thị
    required Widget screen, // màn hình điều hướng tới
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(
        vertical: 8,
      ), // khoảng cách giữa các item
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: ListTile(
        // --- Icon nằm trong vòng tròn pastel ---
        leading: CircleAvatar(
          backgroundColor: Colors.pink.shade100, // nền icon pastel
          child: Icon(icon, color: Colors.pink.shade700), // icon hồng đậm
        ),
        // --- Text menu ---
        title: Text(
          text,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        // --- Mũi tên chỉ sang phải ---
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        // --- Khi bấm thì điều hướng sang màn hình tương ứng ---
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
        },
      ),
    );
  }
}
