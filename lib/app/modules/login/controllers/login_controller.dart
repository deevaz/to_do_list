import 'package:agenda_nusantara/app/data/database_helper.dart';
import 'package:agenda_nusantara/app/data/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  final isObscure = true.obs;
  final isLoading = false.obs;

  final dbHelper = DatabaseHelper();

  void togglePassword() {
    isObscure.value = !isObscure.value;
  }

  Future<void> login() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Gagal',
        'Username dan password tidak boleh kosong!',
        backgroundColor: Colors.red.shade400,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading.value = true;

    try {
      final isSuccess = await dbHelper.login(username, password);

      if (isSuccess) {
        await Get.find<AuthService>().saveSession(true, username);
        Get.offAllNamed('/dashboard');
      } else {
        Get.snackbar(
          'Login Gagal',
          'Username atau password salah!',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      print('e: $e');
      Get.snackbar(
        'Error',
        e.toString(),
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
