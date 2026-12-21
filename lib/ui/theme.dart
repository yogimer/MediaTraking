import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/models.dart';

abstract final class AppColors {
  static const ink = Color(0xFF0A0A0C);
  static const surface = Color(0xFF16161B);
  static const raised = Color(0xFF23232A);
  static const line = Color(0x14FFFFFF);
  static const text = Color(0xFFF2F2F5);
  static const muted = Color(0xFFA3A6B2);
  static const amber = Color(0xFFFFB547);
  static const onAmber = Color(0xFF1C1404);
  static const series = Color(0xFF8FB4FF);
  static const movie = Color(0xFFFF9466);

  /// Only for done, keep and success.
  static const green = Color(0xFF6EDCA8);
  static const boss = Color(0xFFFF6B5E);

  static Color of(MediaType type) => type == MediaType.series ? series : movie;
}

abstract final class AppText {
  static const _heading = 'SpaceGrotesk';

  static const display = TextStyle(
    fontFamily: _heading,
    fontSize: 32,
    height: 1.1,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    color: AppColors.text,
  );
  static const title = TextStyle(
    fontFamily: _heading,
    fontSize: 22,
    height: 1.2,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
    color: AppColors.text,
  );
  static const number = TextStyle(
    fontFamily: _heading,
    fontSize: 24,
    height: 1.1,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    color: AppColors.text,
  );
  static const strong = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.text,
  );
  static const body = TextStyle(
    fontSize: 14,
    height: 1.45,
    color: AppColors.muted,
  );
  static const small = TextStyle(fontSize: 12, color: AppColors.muted);
  static const label = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.7,
    color: AppColors.muted,
  );
}

ThemeData buildTheme() {
  final scheme =
      ColorScheme.fromSeed(
        seedColor: AppColors.amber,
        brightness: Brightness.dark,
      ).copyWith(
        primary: AppColors.amber,
        onPrimary: AppColors.onAmber,
        surface: AppColors.ink,
        onSurface: AppColors.text,
        onSurfaceVariant: AppColors.muted,
        surfaceContainerHigh: AppColors.surface,
        surfaceContainerLow: AppColors.surface,
        error: AppColors.boss,
      );
  final field = OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: const BorderSide(color: AppColors.line),
  );
  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.ink,
    fontFamily: 'Inter',
    splashFactory: InkSparkle.splashFactory,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      systemOverlayStyle: SystemUiOverlayStyle.light,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.surface,
      showDragHandle: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
    ),
    dialogTheme: const DialogThemeData(
      backgroundColor: AppColors.surface,
      titleTextStyle: AppText.title,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      hintStyle: const TextStyle(color: AppColors.muted),
      border: field,
      enabledBorder: field,
      focusedBorder: field.copyWith(
        borderSide: const BorderSide(color: AppColors.amber),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: const Color(0xFF26262D),
      contentTextStyle: const TextStyle(
        fontFamily: 'Inter',
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.text,
      ),
      actionTextColor: AppColors.amber,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Color(0x24FFFFFF)),
      ),
    ),
  );
}
