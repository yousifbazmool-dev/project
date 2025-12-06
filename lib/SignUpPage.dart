import 'package:flutter/material.dart';
import 'auth_service.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _departmentController = TextEditingController();
  final AuthService _authService = AuthService();
  String _message = '';

  void _register() async {
    final username = _usernameController.text;
    final password = _passwordController.text;
    final department = _departmentController.text;

    if (username.isEmpty || password.isEmpty || department.isEmpty) {
      setState(() {
        _message = 'Please fill all fields';
      });
      return;
    }

    await _authService.save(username, password, department: department);

    if (mounted) {
      setState(() {
        _message = 'User registered successfully!';
      });
      // Optionally navigate back after a delay or let user go back manually
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            TextField(
              controller: _departmentController,
              decoration: const InputDecoration(labelText: 'Department'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _register, child: const Text('Sign Up')),
            const SizedBox(height: 10),
            Text(_message, style: const TextStyle(color: Colors.green)),
          ],
        ),
      ),
    );
  }
}
