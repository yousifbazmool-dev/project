import 'package:flutter/material.dart';

class Settingpage extends StatelessWidget {
  const Settingpage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.settings, size: 60, color: Colors.blueAccent),
          SizedBox(height: 20),
          Text(
            'صفحة الإعدادات',
            style: TextStyle(fontSize: 22, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}