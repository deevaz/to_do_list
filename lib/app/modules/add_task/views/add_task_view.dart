import 'package:agenda_nusantara/app/core/themes/app_fonts.dart';
import 'package:agenda_nusantara/app/core/themes/app_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/add_task_controller.dart';

class AddTaskView extends GetView<AddTaskController> {
  const AddTaskView({super.key});

  @override
  Widget build(BuildContext context) {
    final int isImportantInt = Get.arguments?['is_important'] ?? 0;
    final bool isImportant = isImportantInt == 1;
    final Color themeColor = isImportant ? AppStyle.danger : AppStyle.success;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          isImportant ? 'Tambah Tugas Penting' : 'Tambah Tugas Biasa',
          style: AppFonts.xxlMedium.copyWith(color: Colors.white),
        ),
        leading: BackButton(color: Colors.white, onPressed: () => Get.back()),
        backgroundColor: themeColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isImportant) ...[
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: themeColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'PENTING',
                  style: AppFonts.smBold.copyWith(color: themeColor),
                ),
              ),
              const SizedBox(height: 24),
            ],
            Text(
              'TANGGAL JATUH TEMPO',
              style: AppFonts.lgBold.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 8),
            _buildTextField(
              hintText: 'Pilih Tanggal',
              themeColor: themeColor,
              readOnly: true,
              controller: controller.dateController,
              onTap: () => controller.chooseDate(),
              prefixIcon: Icon(
                Icons.calendar_today_outlined,
                size: 20,
                color: themeColor,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'JUDUL TUGAS',
              style: AppFonts.lgBold.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 8),
            _buildTextField(
              hintText: 'Contoh: Submit laporan',
              themeColor: themeColor,
              controller: controller.titleController,
            ),
            const SizedBox(height: 24),
            Text(
              'DESKRIPSI',
              style: AppFonts.lgBold.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 8),
            _buildTextField(
              hintText: 'Jelaskan tugas...',
              themeColor: themeColor,
              maxLines: 4,
              controller: controller.descController,
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: themeColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () => controller.saveTask(),
                child: const Text(
                  'SIMPAN',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String hintText,
    required Color themeColor,
    int maxLines = 1,
    bool readOnly = false,
    VoidCallback? onTap,
    Widget? prefixIcon,
    TextEditingController? controller,
  }) {
    return TextField(
      readOnly: readOnly,
      onTap: onTap,
      maxLines: maxLines,
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: prefixIcon,
        filled: true,
        fillColor: Colors.grey.shade50,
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
          borderSide: BorderSide(color: themeColor, width: 2),
        ),
      ),
    );
  }
}
