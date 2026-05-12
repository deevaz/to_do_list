import 'package:agenda_nusantara/app/core/themes/app_fonts.dart';
import 'package:agenda_nusantara/app/core/themes/app_style.dart';
import 'package:agenda_nusantara/app/core/themes/app_button_style.dart';
import 'package:agenda_nusantara/app/shared/widgets/app_material_round.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/setting_controller.dart';

class SettingView extends GetView<SettingController> {
  const SettingView({super.key});

  Widget _buildTextField({
    required String label,
    required String hint,
    required TextEditingController textController,
    required bool isObscure,
    required VoidCallback toggleObscure,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppFonts.smBold.copyWith(color: Colors.grey.shade700),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: textController,
          obscureText: isObscure,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.grey[50],
            suffixIcon: IconButton(
              icon: Icon(
                isObscure ? Icons.visibility_off : Icons.visibility,
                color: Colors.grey,
              ),
              onPressed: toggleObscure,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppStyle.primary),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Pengaturan',
          style: AppFonts.xxlBold.copyWith(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: AppStyle.primary,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              'Ganti Password',
              style: AppFonts.xlMedium.copyWith(color: AppStyle.grey),
            ),
            const SizedBox(height: 15),
            AppMaterialRound(
              paddingValue: 16,
              child: Column(
                children: [
                  Obx(
                    () => _buildTextField(
                      label: 'PASSWORD SAAT INI',
                      hint: 'Masukkan password lama',
                      textController: controller.oldPasswordController,
                      isObscure: controller.isObscureOld.value,
                      toggleObscure: () => controller.toggleObscureOld(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Obx(
                    () => _buildTextField(
                      label: 'PASSWORD BARU',
                      hint: 'Masukkan password baru',
                      textController: controller.newPasswordController,
                      isObscure: controller.isObscureNew.value,
                      toggleObscure: () => controller.toggleObscureNew(),
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: Obx(
                      () => ElevatedButton(
                        style: AppButtonStyle.primary,
                        onPressed: controller.isLoading.value
                            ? null
                            : () => controller.updatePassword(),
                        child: controller.isLoading.value
                            ? const SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text('SIMPAN'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'DEVELOPER',
              style: AppFonts.xlMedium.copyWith(color: AppStyle.grey),
            ),
            const SizedBox(height: 15),
            AppMaterialRound(
              paddingValue: 10,
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: AppStyle.primary,
                    backgroundImage: AssetImage('assets/profile.png'),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Abdul Aziz', style: AppFonts.lgBold),
                      Text(
                        'NIM: 2241720088',
                        style: AppFonts.smBold.copyWith(color: AppStyle.grey),
                      ),
                      Text(
                        'DEVELOPER APLIKASI',
                        style: AppFonts.smRegular.copyWith(
                          color: AppStyle.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: AppButtonStyle.danger,
                onPressed: () => controller.logout(),
                child: const Text('LOGOUT'),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
