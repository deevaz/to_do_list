import 'package:agenda_nusantara/app/data/database_helper.dart';
import 'package:agenda_nusantara/app/data/models/task_model.dart';
import 'package:agenda_nusantara/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:get/get.dart';

class TaskListController extends GetxController {
  final dbHelper = DatabaseHelper();

  var tasks = <Task>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTasks();
  }

  Future<void> fetchTasks() async {
    isLoading.value = true;
    try {
      final data = await dbHelper.getAllTasks();

      final taskList = data.map((e) => Task.fromMap(e)).toList();
      tasks.assignAll(taskList);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleTaskCompletion(int? id, int isCompleted) async {
    if (id == null) return;
    await dbHelper.updateTaskStatus(id, isCompleted);
    DashboardController.to.refreshDashboard();
    await fetchTasks();
  }
}
