import 'package:agenda_nusantara/app/core/themes/app_button_style.dart';
import 'package:agenda_nusantara/app/core/themes/app_fonts.dart';
import 'package:agenda_nusantara/app/core/themes/app_style.dart';
import 'package:agenda_nusantara/app/data/database_helper.dart';
import 'package:agenda_nusantara/app/data/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingController extends GetxController {
  final dbHelper = DatabaseHelper();

  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();

  final isObscureOld = true.obs;
  final isObscureNew = true.obs;
  final isLoading = false.obs;

  void toggleObscureOld() => isObscureOld.value = !isObscureOld.value;
  void toggleObscureNew() => isObscureNew.value = !isObscureNew.value;

  Future<void> updatePassword() async {
    final oldPass = oldPasswordController.text.trim();
    final newPass = newPasswordController.text.trim();

    if (oldPass.isEmpty || newPass.isEmpty) {
      _showSnackbar('Gagal', 'Semua field harus diisi', isError: true);
      return;
    }

    isLoading.value = true;

    try {
      final isOldValid = await dbHelper.checkOldPassword(oldPass);

      if (!isOldValid) {
        _showSnackbar('Gagal', 'Password saat ini salah!', isError: true);
        return;
      }

      final result = await dbHelper.updatePassword(newPass);

      if (result > 0) {
        _showSnackbar('Berhasil', 'Password berhasil diperbarui');
        oldPasswordController.clear();
        newPasswordController.clear();
      } else {
        _showSnackbar('Error', 'Gagal memperbarui database', isError: true);
      }
    } catch (e) {
      _showSnackbar('Error', 'Terjadi kesalahan: $e', isError: true);
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    showLogoutDialog();
  }

  void _showSnackbar(String title, String message, {bool isError = false}) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: isError ? AppStyle.danger : AppStyle.success,
      colorText: AppStyle.white,
      margin: const EdgeInsets.all(20),
    );
  }

  void showLogoutDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppStyle.danger.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.logout_rounded,
                  color: AppStyle.danger,
                  size: 32,
                ),
              ),
              const SizedBox(height: 16),
              Text('Logout', style: AppFonts.xlSemiBold),
              const SizedBox(height: 8),
              Text(
                'Apakah anda yakin ingin keluar dari aplikasi Agenda Nusantara?',
                textAlign: TextAlign.center,
                style: AppFonts.mdRegular.copyWith(color: Colors.grey),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      child: Text(
                        'Batal',
                        style: TextStyle(color: AppStyle.grey),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: AppButtonStyle.danger,
                      onPressed: () => Get.find<AuthService>().logout(),
                      child: const Text(
                        'Keluar',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void onClose() {
    oldPasswordController.dispose();
    newPasswordController.dispose();
    super.onClose();
  }
}
