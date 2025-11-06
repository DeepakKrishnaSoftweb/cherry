import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../storage/app_storage.dart';

/// The class [AppStrings] provides a convenient way to access string constants within the app.

late SharedPreferences kSharedPreferences;
GetStorage box = GetStorage();
Storage storage = Storage();

abstract final class AppStrings {
  AppStrings._();
  static const String appName = 'Cherry';
}

extension StringCasingExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }
}