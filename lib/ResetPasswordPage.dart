import 'package:flutter/material.dart';
import 'auth_service.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _oldPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final AuthService _authService = AuthService();
  String _message = '';

  void _resetPassword() async {
    final username = _usernameController.text;
    final oldPassword = _oldPasswordController.text;
    final newPassword = _newPasswordController.text;

    if (username.isEmpty || oldPassword.isEmpty || newPassword.isEmpty) {
      setState(() {
        _message = 'Please fill all fields';
      });
      return;
    }

    final isValid = await _authService.checkValue(username, oldPassword);
    if (!isValid) {
      setState(() {
        _message = 'Invalid username or old password';
      });
      return;
    }

    // Attempt to save (update) with new password.
    // The service handles preserving the department if it already exists basically.
    // Wait, the current implementation of SAVE does try to find existing department.
    await _authService.save(username, newPassword);

    if (mounted) {
      setState(() {
        _message = 'Password updated successfully!';
        // Clear fields?
        _oldPasswordController.clear();
        _newPasswordController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reset Password')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            TextField(
              controller: _oldPasswordController,
              decoration: const InputDecoration(labelText: 'Old Password'),
              obscureText: true,
            ),
            TextField(
              controller: _newPasswordController,
              decoration: const InputDecoration(labelText: 'New Password'),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _resetPassword,
              child: const Text('Change Password'),
            ),
            const SizedBox(height: 10),
            Text(
              _message,
              style: TextStyle(
                color: _message.contains('success') ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
