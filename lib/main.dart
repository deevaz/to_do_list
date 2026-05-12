import 'package:agenda_nusantara/app/core/themes/app_style.dart';
import 'package:agenda_nusantara/app/data/services/auth_service.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'app/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);
  await Get.putAsync(() => AuthService().init());
  runApp(
    GetMaterialApp(
      title: "Agenda Nusantara",
      initialRoute: Get.find<AuthService>().isLoggedIn
          ? '/dashboard'
          : '/login',
      getPages: AppPages.routes,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppStyle.primary,
          primary: AppStyle.primary,
        ),
      ),
    ),
  );
}
