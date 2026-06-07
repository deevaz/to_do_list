import 'package:agenda_nusantara/app/core/themes/app_fonts.dart';
import 'package:agenda_nusantara/app/core/themes/app_style.dart';
import 'package:agenda_nusantara/app/data/models/task_model.dart';
import 'package:agenda_nusantara/app/shared/widgets/app_material_round.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/task_list_controller.dart';

class TaskListView extends GetView<TaskListController> {
  const TaskListView({super.key});

  Widget _buildTaskItem(Task task) {
    final bool isImportant = task.isImportant == 1;
    final bool isCompleted = task.isCompleted == 1;

    return AppMaterialRound(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        onTap: () =>
            controller.toggleTaskCompletion(task.id, isCompleted ? 0 : 1),
        onLongPress: () => Get.defaultDialog(
          title: 'Hapus Tugas',
          middleText: 'Apakah Anda yakin ingin menghapus tugas ini?',
          textCancel: 'Batal',
          textConfirm: 'Hapus',
          confirmTextColor: Colors.white,
          buttonColor: AppStyle.danger,
          onConfirm: () async {
            await controller.dbHelper.deleteTask(task.id!);
            controller.fetchTasks();
            Get.back();
          },
        ),
        leading: Checkbox(
          value: isCompleted,
          activeColor: AppStyle.primary,
          onChanged: (bool? value) {
            controller.toggleTaskCompletion(task.id, value == true ? 1 : 0);
          },
        ),
        title: Text(
          task.title,
          style: AppFonts.xlSemiBold.copyWith(
            decoration: isCompleted ? TextDecoration.lineThrough : null,
            color: isCompleted ? Colors.grey : Colors.black87,
          ),
        ),
        subtitle: Text(
          '${task.dueDate} • ${isImportant ? 'Penting' : 'Biasa'}',
          style: AppFonts.mdRegular.copyWith(color: Colors.grey),
        ),
        trailing: Icon(
          Icons.play_arrow_rounded,
          size: 30,
          color: isImportant ? AppStyle.danger : AppStyle.success,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Daftar Tugas',
          style: AppFonts.xxlBold.copyWith(color: Colors.white),
        ),
        backgroundColor: AppStyle.primary,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.tasks.isEmpty) {
          return Center(
            child: Text(
              'Belum ada tugas',
              style: AppFonts.mdMedium.copyWith(color: Colors.grey),
            ),
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: controller.tasks.length,
          itemBuilder: (context, index) {
            final task = controller.tasks[index];
            return _buildTaskItem(task);
          },
          separatorBuilder: (context, index) => const SizedBox(height: 12),
        );
      }),
    );
  }
}
