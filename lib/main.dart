import 'package:flutter/material.dart';

void main() {
  runApp(const MyTasbeehApp());
}

class MyTasbeehApp extends StatelessWidget {
  const MyTasbeehApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'المسبحة الإلكترونية',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFE0F7FA),
        fontFamily: 'Arial',
      ),
      home: const TasbeehScreen(),
    );
  }
}

class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  int subhanCount = 0;
  int hamdCount = 0;
  int akbarCount = 0;

  void _incrementSubhan() => setState(() => subhanCount++);
  void _incrementHamd() => setState(() => hamdCount++);
  void _incrementAkbar() => setState(() => akbarCount++);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal.shade100,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          '🌿 المسبحة الإلكترونية',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTasbeehCard(
                  title: 'سبحان الله',
                  count: subhanCount,
                  color: Colors.blueAccent,
                  onPressed: _incrementSubhan,
                ),
                const SizedBox(height: 20),
                _buildTasbeehCard(
                  title: 'الحمد لله',
                  count: hamdCount,
                  color: Colors.green,
                  onPressed: _incrementHamd,
                ),
                const SizedBox(height: 20),
                _buildTasbeehCard(
                  title: 'الله أكبر',
                  count: akbarCount,
                  color: Colors.deepOrange,
                  onPressed: _incrementAkbar,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTasbeehCard({
    required String title,
    required int count,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '$count',
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 50,
                  vertical: 14,
                ),
              ),
              onPressed: onPressed,
              child: const Text(
                'اضغط',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}