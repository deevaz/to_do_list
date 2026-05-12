import 'package:agenda_nusantara/app/core/themes/app_style.dart';
import 'package:agenda_nusantara/app/data/database_helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddTaskController extends GetxController {
  final dbHelper = DatabaseHelper();

  final titleController = TextEditingController();
  final descController = TextEditingController();
  final dateController = TextEditingController();

  var selectedDate = ''.obs;
  int isImportant = 0;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      isImportant = Get.arguments['is_important'] ?? 0;
    }
  }

  void chooseDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: Get.context!,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),

      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: isImportant == 1 ? AppStyle.danger : AppStyle.success,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat(
        'dd MMMM yyyy',
        'id_ID',
      ).format(pickedDate);
      selectedDate.value = formattedDate;
      dateController.text = formattedDate;
    }
  }

  void saveTask() async {
    if (titleController.text.isEmpty || selectedDate.value.isEmpty) {
      Get.snackbar(
        'Oops',
        'Judul dan Tanggal wajib diisi!',
        backgroundColor: AppStyle.danger,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(10),
      );
      return;
    }

    await dbHelper.insertTask({
      'title': titleController.text,
      'description': descController.text,
      'due_date': selectedDate.value,
      'is_important': isImportant,
      'is_completed': 0,
    });

    Get.back(result: true);
    Get.snackbar(
      'Sukses',
      'Tugas berhasil disimpan',
      backgroundColor: AppStyle.success,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(10),
    );
  }
}
