import 'package:cherry/services/notification_service.dart';
import 'package:cherry/theme/theme_config.dart';
import 'package:cherry/utils/storage/app_storage.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';
import 'package:get/get.dart';
import 'controllers/chat_controller.dart';
import 'controllers/network_controller.dart';
import 'firebase_options.dart';
import 'routes/app_pages.dart';
import 'utils/constants/app_constants/app_strings.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  Get.put(NetworkController());
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  NotificationService().init();
  await GetStorage.init();
  box = GetStorage();
  storage = Storage();
  box.remove('chatId');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeColor.lightThemeData,
      darkTheme: ThemeColor.lightThemeData,
      themeMode: ThemeMode.system,
      initialRoute: AppPages.initial,
      getPages: AppPages.pages,
    );
  }
}
