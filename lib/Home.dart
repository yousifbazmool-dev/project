import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.home, size: 60, color: Colors.blueAccent),
          SizedBox(height: 20),
          Text(
            'مرحبًا بك في الصفحة الرئيسية',
            style: TextStyle(fontSize: 22, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}