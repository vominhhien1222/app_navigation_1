import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'tab1_screen.dart';
import 'tab2_screen.dart';
import 'tab3_screen.dart';
import 'profile_screen.dart';

// 🔹 HomeScreen: màn hình chính sau login
//  - AppBar: avatar bên trái → mở Profile
//  - Drawer: menu trượt từ trái
//  - Body: hiển thị Dashboard hoặc các tab
//  - BottomNavigationBar: điều hướng giữa 4 màn hình
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Biến lưu tab hiện tại (0 = Dashboard, 1 = Tab1, 2 = Tab2, 3 = Tab3)
  int _currentIndex = 0;

  // Danh sách các màn hình ứng với từng tab
  final List<Widget> _tabs = const [
    DashboardScreen(),
    Tab1Screen(),
    Tab2Screen(),
    Tab3Screen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ================== APPBAR ==================
      appBar: AppBar(
        backgroundColor: Colors.transparent, // làm AppBar trong suốt
        elevation: 0, // bỏ bóng
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            // Khi bấm vào avatar → mở ProfileScreen
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            },
            child: const CircleAvatar(
              backgroundImage: AssetImage("assets/user.png"), // ảnh avatar demo
            ),
          ),
        ),
      ),

      // ================== DRAWER ==================
      drawer: Drawer(
        child: Column(
          children: [
            // --- Header của Drawer: hiển thị thông tin user ---
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                color: Colors.pink.shade300, // màu nền header
              ),
              accountName: const Text("Albert Florest"), // tên user
              accountEmail: const Text("albert@example.com"), // email user
              currentAccountPicture: const CircleAvatar(
                backgroundImage: AssetImage("assets/user.png"), // avatar user
              ),
            ),

            // --- Menu item: Profile ---
            ListTile(
              leading: const Icon(Icons.person), // icon
              title: const Text("Profile"), // text
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfileScreen()),
                );
              },
            ),

            // --- Menu item: Notification ---
            ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text("Notification"),
              onTap: () {
                // TODO: Điều hướng sang NotificationScreen nếu có
              },
            ),

            // --- Menu item: Settings ---
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
              onTap: () {
                // TODO: Điều hướng sang SettingsScreen nếu có
              },
            ),

            const Spacer(), // đẩy nút Logout xuống cuối Drawer
            // --- Logout ---
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Logout"),
              onTap: () {
                // Khi logout → quay lại màn Login
                Navigator.pushReplacementNamed(context, "/login");
              },
            ),
          ],
        ),
      ),

      // ================== BODY ==================
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300), // hiệu ứng chuyển tab
        child: _tabs[_currentIndex], // hiển thị màn hình theo tab hiện tại
      ),

      // ================== BOTTOM NAVIGATION ==================
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0), // khoảng cách để tạo hiệu ứng nổi
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30), // bo góc thanh nav
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed, // cho phép nhiều item
            backgroundColor: Colors.black87, // màu nền thanh nav
            selectedItemColor: Colors.white, // màu icon khi chọn
            unselectedItemColor: Colors.white54, // màu icon chưa chọn
            currentIndex: _currentIndex, // tab hiện tại
            onTap: (index) {
              // Khi bấm vào item → đổi tab
              setState(() => _currentIndex = index);
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(
                icon: Icon(Icons.grid_view),
                label: "Tab 1",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.bar_chart),
                label: "Tab 2",
              ),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: "Tab 3"),
            ],
          ),
        ),
      ),
    );
  }
}
