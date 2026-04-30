import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

ThemeData lightMode = ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    surface: Colors.grey.shade300,
    primary: Colors.grey.shade200,
    secondary: Colors.white,
    inverseSurface: Colors.grey.shade700,
  ),
  dividerTheme: const DividerThemeData(color: Colors.transparent),
  scaffoldBackgroundColor: Colors.grey.shade300,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    scrolledUnderElevation: 0,
    foregroundColor: Colors.grey.shade700,
    iconTheme: const IconThemeData(color: Colors.black),
    systemOverlayStyle: SystemUiOverlayStyle.dark,
  ),
  drawerTheme: DrawerThemeData(
    backgroundColor: Colors.grey.shade300,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
  ),
  dialogTheme: DialogThemeData(
    backgroundColor: Colors.grey.shade300,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  ),
);

ThemeData darkMode = ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    surface: Colors.grey.shade900,
    primary: Colors.grey.shade800,
    secondary: Colors.black,
    inverseSurface: Colors.grey.shade100,
  ),
  dividerTheme: const DividerThemeData(color: Colors.transparent),
  scaffoldBackgroundColor: Colors.grey.shade900,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    scrolledUnderElevation: 0,
    foregroundColor: Colors.grey.shade100,
    iconTheme: const IconThemeData(color: Colors.white),
    systemOverlayStyle: SystemUiOverlayStyle.light,
  ),
  drawerTheme: DrawerThemeData(
    backgroundColor: Colors.grey.shade900,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
  ),
  dialogTheme: DialogThemeData(
    backgroundColor: Colors.grey.shade900,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  ),
);
