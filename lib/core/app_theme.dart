import 'package:flutter/material.dart';

/// پالت رنگ اپ — دقیقاً مطابق مرجع بصری: پس‌زمینه مشکی عمیق و بنفش نئونی.
class AppColors {
  AppColors._();

  static const Color background = Color(0xFF0A0A0F);
  static const Color accent = Color(0xFFBF00FF);

  // دکمه‌ها
  static const Color buttonTop = Color(0xFF1D1626);
  static const Color buttonBottom = Color(0xFF120D19);
  static const Color buttonTopPressed = Color(0xFF2A2038);
  static const Color buttonBottomPressed = Color(0xFF1A1326);
  static const Color buttonBorder = Color(0x80BF00FF); // ۵۰٪ بنفش
  static const Color buttonBorderPressed = Color(
    0xE5D56EFF,
  ); // ۹۰٪ بنفش روشن‌تر
  static const Color textPrimary = Color(0xFFF4F0FA);

  // دکمه مساوی (بنفش توپر)
  static const Color equalsTop = Color(0xFFD24DFF);
  static const Color equalsBottom = Color(0xFFA414E8);
  static const Color equalsBorder = Color(0xD9E296FF);

  // نمایشگر
  static const Color displayTop = Color(0xFF150C1F);
  static const Color displayBottom = Color(0xFF0F0C18);
  static const Color displayBorder = Color(0xBFBF00FF); // ۷۵٪ بنفش
  static const Color displayExpr = Color(0xD9D696FF); // ۸۵٪ بنفش روشن
  static const Color displayError = Color(0xFFFFB6C1);

  // عنوان و خط تزئینی
  static const Color title = Color(0xFFF6EBFF);
}

/// استایل‌های متنی مشترک.
class AppTextStyles {
  AppTextStyles._();

  static const TextStyle title = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.5,
    color: AppColors.title,
    shadows: [
      Shadow(color: Color(0xDDEEBEFF), blurRadius: 14),
      Shadow(color: Color(0x99BF00FF), blurRadius: 40),
    ],
  );

  static const TextStyle result = TextStyle(
    fontSize: 56,
    height: 1.15,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    shadows: [Shadow(color: Color(0x47FFFFFF), blurRadius: 18)],
  );

  static const TextStyle resultError = TextStyle(
    fontSize: 24,
    height: 1.3,
    fontWeight: FontWeight.w700,
    color: AppColors.displayError,
    shadows: [Shadow(color: Color(0x59FF7878), blurRadius: 14)],
  );

  static const TextStyle expression = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.displayExpr,
  );
}
