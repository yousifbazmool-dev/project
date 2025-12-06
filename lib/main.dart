import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2C3E50), Color(0xFF4CA1AF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const CircleAvatar(
                    radius: 70.0,
                    backgroundImage: AssetImage(
                      'images/ReLens-ReLens_Image__2024-06-18_19_49_003000x4000.jpg',
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  'يوسف بازمول',
                  style: TextStyle(
                    fontSize: 38.0,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                  ),
                ),
                const Text(
                  'مبرمج تطبيقات',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 22.0,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 15),
                Container(
                  width: 220.0,
                  child: const Divider(color: Colors.white54, thickness: 1),
                ),
                const SizedBox(height: 10),

                buildCard(Icons.phone, '+967 773 278 385'),
                buildCard(Icons.email, 'yousifbazmool.com'),

                const SizedBox(height: 15),

                const Text(
                  'مهاراتي',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    SkillIcon(icon: Icons.flutter_dash, label: 'Flutter'),
                    SkillIcon(icon: Icons.code, label: 'Python'),
                    SkillIcon(icon: Icons.web, label: 'HTML'),
                  ],
                ),

                const SizedBox(height: 25),
                const Text(
                  '"استمر في التعلم، فكل سطر كود يقربك من هدفك"',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Card buildCard(IconData icon, String text) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 5,
      child: ListTile(
        leading: Icon(icon, color: Colors.cyan),
        title: Text(
          text,
          style: const TextStyle(color: Colors.black87, fontSize: 20.0),
        ),
      ),
    );
  }
}

class SkillIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  const SkillIcon({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: Colors.white24,
            radius: 28,
            child: Icon(icon, color: Colors.cyanAccent, size: 32),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
