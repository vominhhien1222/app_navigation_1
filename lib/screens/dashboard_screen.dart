import 'package:flutter/material.dart';

// 🔹 DashboardScreen: Anime/Kawaii style
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // 🌸 Nền gradient pastel
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFFDEE9), Color(0xFFB5FFFC)], // hồng → xanh mint
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🌸 Card chào mừng
            _buildAnimeCard(
              title: "Welcome back!",
              subtitle: "Have a kawaii day 🌸",
              color: Colors.pink.shade100,
              icon: Icons.favorite,
            ),
            const SizedBox(height: 16),

            // 🌸 Card “Daily Task”
            _buildAnimeCard(
              title: "Daily Quest 🎀",
              subtitle: "Complete 3 tasks to earn rewards",
              color: Colors.purple.shade100,
              icon: Icons.star,
            ),
            const SizedBox(height: 16),

            // 🌸 Card “Upcoming Event”
            _buildAnimeCard(
              title: "Upcoming Event 🍰",
              subtitle: "Anime Expo on 25 Nov",
              color: Colors.yellow.shade100,
              icon: Icons.cake,
            ),
            const SizedBox(height: 16),

            // 🌸 Card “Friends”
            _buildAnimeCard(
              title: "Friends 🐱",
              subtitle: "See what your nakama are doing",
              color: Colors.blue.shade100,
              icon: Icons.group,
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Widget helper: Anime card
  Widget _buildAnimeCard({
    required String title,
    required String subtitle,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24), // bo góc mềm mại
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon cute
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.white,
            child: Icon(icon, size: 30, color: Colors.pink.shade400),
          ),
          const SizedBox(width: 16),

          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 6),
                Text(subtitle, style: const TextStyle(color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
