import 'dart:io';
import 'package:path_provider/path_provider.dart';

class AuthService {
  Future<String> _getFilePath() async {
    final directory = await getApplicationSupportDirectory();
    return '${directory.path}/sign_file.txt';
  }

  Future<bool> checkValue(String username, String password) async {
    try {
      final path = await _getFilePath();
      final file = File(path);
      if (!await file.exists()) return false;

      final lines = await file.readAsLines();
      for (var line in lines) {
        // Format: username_..., password_..., department_...
        final parts = line.split(', ');
        if (parts.length >= 2) {
          final storedUsername = parts[0].split('_')[1];
          final storedPassword = parts[1].split('_')[1];

          if (storedUsername == username && storedPassword == password) {
            return true;
          }
        }
      }
      return false;
    } catch (e) {
      print('Error in checkValue: $e');
      return false;
    }
  }

  Future<void> save(
    String username,
    String password, {
    String? department,
  }) async {
    try {
      final path = await _getFilePath();
      final file = File(path);
      List<String> lines = [];

      if (await file.exists()) {
        lines = await file.readAsLines();
      }

      String? existingDepartment;
      // Check if user exists to preserve department if not provided (for reset password)
      int userIndex = -1;

      for (int i = 0; i < lines.length; i++) {
        final parts = lines[i].split(', ');
        if (parts.length >= 3) {
          final storedUsername = parts[0].split('_')[1];
          if (storedUsername == username) {
            userIndex = i;
            existingDepartment = parts[2].split('_')[1];
            break;
          }
        }
      }

      final deptToSave = department ?? existingDepartment ?? 'Unknown';
      final newLine =
          'username_$username, password_$password, department_$deptToSave';

      if (userIndex != -1) {
        // Update existing user
        lines[userIndex] = newLine;
      } else {
        // Add new user
        lines.add(newLine);
      }

      await file.writeAsString(lines.join('\n'));
    } catch (e) {
      print('Error in save: $e');
    }
  }
}
