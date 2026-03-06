// splash_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skin_fungus_ui_only/core/constant/route.dart';
import 'dart:async';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  void _navigateToNextScreen() {
    // --- تم التعديل هنا (الحل النهائي) ---
    // المؤقت الآن ذكي ويتحقق من المسار الحالي قبل الانتقال
    Timer(const Duration(seconds: 3), () {
      // تحقق مما إذا كانت شاشة البداية لا تزال هي الشاشة النشطة
      // هذا يمنع المؤقت من مقاطعة عمليات الانتقال الأخرى (مثل العودة من جوجل)
      if (Get.currentRoute == AppRoute.initialRoute) {
        Get.offAllNamed(AppRoute.authGate);
      }
    });
    // ------------------------------------
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.medical_services_outlined,
                size: 60,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 32),
            Text(
              '182'.tr, // 'كاشف الفطريات الجلدية'
              style: theme.textTheme.displayMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              '183'.tr, // 'يعمل بالذكاء الاصطناعي'
              style: theme.textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 48),
            SizedBox(
              width: 40,
              height: 40,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                valueColor:
                    AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}