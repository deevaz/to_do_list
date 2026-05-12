import 'package:agenda_nusantara/app/core/themes/app_style.dart';
import 'package:flutter/material.dart';

class AppButtonStyle {
  static final ButtonStyle primary = ElevatedButton.styleFrom(
    backgroundColor: AppStyle.primary,
    foregroundColor: AppStyle.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 30.0),
    textStyle: const TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
      color: AppStyle.white,
    ),
  );

  static final ButtonStyle danger = ElevatedButton.styleFrom(
    backgroundColor: AppStyle.danger,
    foregroundColor: AppStyle.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
    textStyle: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.bold,
      color: AppStyle.white,
    ),
  );
}
