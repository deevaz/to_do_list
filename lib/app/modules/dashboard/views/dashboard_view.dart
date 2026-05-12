import 'package:agenda_nusantara/app/core/themes/app_fonts.dart';
import 'package:agenda_nusantara/app/core/themes/app_style.dart';
import 'package:agenda_nusantara/app/shared/widgets/app_material_round.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});
  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat(
      'EEEE, d MMMM y',
      'id_ID',
    ).format(DateTime.now());
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Beranda',
          style: AppFonts.xxlMedium.copyWith(color: Colors.white),
        ),
        automaticallyImplyLeading: false,
        backgroundColor: AppStyle.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text('Halo, ${controller.displayName}!', style: AppFonts.xxlMedium),
            Text(
              formattedDate,
              style: AppFonts.mdRegular.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            Obx(
              () => Row(
                children: [
                  Expanded(
                    child: AppMaterialRound(
                      paddingValue: 15,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tugas Selesai',
                            style: AppFonts.lgMedium.copyWith(
                              color: AppStyle.grey,
                            ),
                          ),
                          Text(
                            '${controller.totalCompleted.value}',
                            style: AppFonts.xxxlBold.copyWith(
                              color: AppStyle.success,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: AppMaterialRound(
                      paddingValue: 15,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Belum Selesai',
                            style: AppFonts.lgMedium.copyWith(
                              color: AppStyle.grey,
                            ),
                          ),
                          Text(
                            '${controller.totalPending.value}',
                            style: AppFonts.xxxlBold.copyWith(
                              color: AppStyle.danger,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _buildChart(),
            const SizedBox(height: 20),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 2.0,
              children: [
                _appButton(
                  'Tambah Tugas Biasa',
                  AppStyle.success,
                  const Icon(
                    Icons.add_circle_outline,
                    color: Colors.white,
                    size: 32,
                  ),
                  () => Get.toNamed(
                    '/add-task',
                    arguments: {'is_important': 0},
                  )?.then((_) => controller.fetchStatistics()),
                ),
                _appButton(
                  'Tambah Tugas Penting',
                  AppStyle.danger,
                  const Icon(Icons.add_alert, color: Colors.white, size: 32),
                  () => Get.toNamed(
                    '/add-task',
                    arguments: {'is_important': 1},
                  )?.then((_) => controller.fetchStatistics()),
                ),
                _appButton(
                  'Daftar Tugas',
                  AppStyle.info,
                  const Icon(Icons.list_alt, color: Colors.white, size: 32),
                  () => Get.toNamed(
                    '/task-list',
                  )?.then((_) => controller.fetchStatistics()),
                ),
                _appButton(
                  'Pengaturan',
                  AppStyle.warning,
                  const Icon(Icons.settings, color: Colors.white, size: 32),
                  () => Get.toNamed('/setting'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget _appButton(
  String title,
  Color color,
  Widget icon,
  VoidCallback? onPressed,
) {
  return InkWell(
    onTap: onPressed,
    child: AppMaterialRound(
      paddingValue: 10,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 10,
        children: [
          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(padding: const EdgeInsets.all(8.0), child: icon),
          ),
          Text(title, style: AppFonts.lgSemiBold),
        ],
      ),
    ),
  );
}

Widget _buildChart() {
  final controller = Get.find<DashboardController>();
  return AppMaterialRound(
    paddingValue: 10,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'TUGAS SELESAI / HARI',
          style: AppFonts.xlSemiBold.copyWith(color: AppStyle.grey),
        ),
        const SizedBox(height: 20),
        AspectRatio(
          aspectRatio: 2.0,
          child: Obx(
            () => BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY:
                    (controller.weeklyData.reduce((a, b) => a > b ? a : b) + 2),
                barTouchData: BarTouchData(enabled: true),
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const days = [
                          'Sen',
                          'Sel',
                          'Rab',
                          'Kam',
                          'Jum',
                          'Sab',
                          'Min',
                        ];
                        return Text(
                          days[value.toInt()],
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        );
                      },
                    ),
                  ),
                  leftTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                barGroups: controller.weeklyData.asMap().entries.map((e) {
                  return BarChartGroupData(
                    x: e.key,
                    barRods: [
                      BarChartRodData(
                        toY: e.value,
                        color: AppStyle.primary,
                        width: 40,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
