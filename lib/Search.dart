import 'package:flutter/material.dart';

class Searchpage extends StatelessWidget {
  const Searchpage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search, size: 60, color: Colors.blueAccent),
          SizedBox(height: 20),
          Text(
            'صفحة البحث',
            style: TextStyle(fontSize: 22, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}