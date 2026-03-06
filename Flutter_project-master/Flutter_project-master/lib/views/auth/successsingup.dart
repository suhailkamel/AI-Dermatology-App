// successsingup.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:skin_fungus_ui_only/controllers/auth/successsignup_controller.dart';
import 'package:skin_fungus_ui_only/core/constant/images.dart';

class Successsingup extends StatelessWidget {
  const Successsingup({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SuccesssingupControllerimp());
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          _buildHeader(context),
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 150, left: 24, right: 24),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 15,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '101'.tr, // 'نجاح'
                    style: theme.textTheme.displayLarge
                        ?.copyWith(color: theme.colorScheme.primary),
                  ),
                  const SizedBox(height: 24),
                  Lottie.asset(AppImagesAssets.success, height: 180),
                  const SizedBox(height: 24),
                  Text(
                    '132'.tr, // 'تم إنشاء حسابك بنجاح'
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '133'.tr, // 'سيتم توجيهك إلى صفحة تسجيل الدخول الآن...'
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.4,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withOpacity(0.9),
      ),
    );
  }
}