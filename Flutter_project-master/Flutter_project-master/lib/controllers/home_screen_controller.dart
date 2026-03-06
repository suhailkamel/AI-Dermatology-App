// home_screen_controller.dart

import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:skin_fungus_ui_only/core/constant/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skin_fungus_ui_only/controllers/analysis_controller.dart';
import 'package:skin_fungus_ui_only/core/constant/route.dart';
import 'package:skin_fungus_ui_only/views/home_content.dart';
import 'package:skin_fungus_ui_only/views/profile_screen.dart';

class HomeScreenController extends GetxController {
  var currentPageIndex = 0.obs;

  final List<Widget> pages = [
    const HomeContent(),
    ProfileScreen(),
  ];

  void changePage(int index) {
    currentPageIndex.value = index;
  }

  // --- تم التعديل هنا ---
  @override
  void onReady() {
    super.onReady();
    // عند فتح الشاشة، قم بإظهار إشعار التعليمات
    _showInstructionsSnackbar();
  }


  void _showInstructionsSnackbar() {
    Get.snackbar(
      '141'.tr, // عنوان الإشعار
      '142'.tr, // نص الإشعار
      icon: const Icon(Icons.info_outline, color: Colors.white, size: 28),
      snackPosition: SnackPosition.TOP, // يظهر في الأعلى
      backgroundColor: AppTheme.primaryColor.withOpacity(0.95),
      colorText: Colors.white,
      borderRadius: AppTheme.radiusL,
      margin: const EdgeInsets.all(AppTheme.spacingM),
      duration: const Duration(seconds: 60), // مدة الظهور: دقيقة واحدة
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
      forwardAnimationCurve: Curves.easeOutBack,
      reverseAnimationCurve: Curves.easeInBack,
      boxShadows: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          blurRadius: 10,
          spreadRadius: 2,
        )
      ],
    );
  }
  // ----------------------

  var isLoading = false.obs;
  final ImagePicker _picker = ImagePicker();

  void pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      _handleImageSelection(File(image.path));
    }
  }

  void pickImageFromCamera() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      _handleImageSelection(File(image.path));
    }
  }

  void _handleImageSelection(File imageFile) {
    isLoading.value = true;
    Get.put(AnalysisController(imageFile));
    Get.toNamed(AppRoute.analysis)?.then((_) {
      isLoading.value = false;
    });
  }
}