import 'package:flutter/material.dart';

class Accountpage extends StatelessWidget {
  const Accountpage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.account_circle, size: 60, color: Colors.blueAccent),
          SizedBox(height: 20),
          Text(
            'صفحة الحساب',
            style: TextStyle(fontSize: 22, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}