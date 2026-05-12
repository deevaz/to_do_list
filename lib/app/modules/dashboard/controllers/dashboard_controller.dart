import 'package:agenda_nusantara/app/data/database_helper.dart';
import 'package:agenda_nusantara/app/data/services/auth_service.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class DashboardController extends GetxController {
  static DashboardController get to => Get.find<DashboardController>();
  final dbHelper = DatabaseHelper();
  final authService = Get.find<AuthService>();

  var totalCompleted = 0.obs;
  var totalPending = 0.obs;
  var weeklyData = <double>[0, 0, 0, 0, 0, 0, 0].obs;

  String get displayName => authService.username;

  @override
  void onInit() {
    super.onInit();
    refreshDashboard();
  }

  Future<void> refreshDashboard() async {
    await fetchStatistics();
    await fetchWeeklyTaskStats();
  }

  Future<void> fetchWeeklyTaskStats() async {
    final List<Map<String, dynamic>> rawData = await dbHelper
        .getCompletedTasksPerDay();
    List<double> freshData = List.filled(7, 0.0);

    for (var row in rawData) {
      try {
        DateTime date = DateFormat(
          'dd MMMM yyyy',
          'id_ID',
        ).parse(row['due_date']);
        int dayIndex = date.weekday - 1;
        if (dayIndex >= 0 && dayIndex < 7) {
          freshData[dayIndex] = (row['count'] as int).toDouble();
        }
      } catch (e) {
        print("Error parsing date: $e");
      }
    }
    weeklyData.value = freshData;
  }

  Future<void> fetchStatistics() async {
    totalCompleted.value = await dbHelper.getCompletedCount();
    totalPending.value = await dbHelper.getPendingCount();
  }
}
