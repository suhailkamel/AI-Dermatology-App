// main.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skin_fungus_ui_only/controllers/LocaleController.dart';
import 'package:skin_fungus_ui_only/core/constant/app_theme.dart';
import 'package:skin_fungus_ui_only/core/localization/translation.dart';
import 'package:skin_fungus_ui_only/core/services/services.dart';
import 'package:skin_fungus_ui_only/routes.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initalServices();

  await Supabase.initialize(
    url: 'https://uvwusssyhvkexrccabfo.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InV2d3Vzc3N5aHZrZXhyY2NhYmZvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTU1MjMyMTksImV4cCI6MjA3MTA5OTIxOX0.HTODg3pHDvWvpnrR3R0AZvoWPl2EaiaHndOnlvaWMa4',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final LocaleController controller = Get.put(LocaleController());

    return GetMaterialApp(
      title: '104'.tr,
      translations: MyTranslation(),
      locale: controller.language,
      fallbackLocale: const Locale('en'),
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,

      getPages: routes,
    );
  }
}