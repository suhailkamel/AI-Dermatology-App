import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:skin_fungus_ui_only/core/constant/app_theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:skin_fungus_ui_only/core/services/local_auth_service.dart';

class ProfileController extends GetxController {
  final SupabaseClient supabase = Supabase.instance.client;

  Rx<User?> user = Rx<User?>(null);
  RxString userFullName = ''.obs;
  var isDarkMode = false.obs;
  var isBiometricEnabled = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserData();
    isDarkMode.value = Get.isDarkMode;
    loadBiometricStatus();
  }

  void loadUserData() {
    user.value = supabase.auth.currentUser;
    if (user.value != null) {
      final firstName = user.value?.userMetadata?['first_name'] ?? '';
      final lastName = user.value?.userMetadata?['last_name'] ?? '';
      userFullName.value = '$firstName $lastName'.trim();
    }
  }

  Future<void> loadBiometricStatus() async {
    final prefs = await SharedPreferences.getInstance();
    isBiometricEnabled.value = prefs.getBool('isBiometricEnabled') ?? false;
  }

  Future<void> toggleBiometrics(bool enable) async {
    final prefs = await SharedPreferences.getInstance();

    if (enable) {
      final canAuth = await LocalAuthService.canAuthenticate();
      if (!canAuth) {
        Get.snackbar('100'.tr, '176'.tr);
        return;
      }

      final isAuthenticated = await LocalAuthService.authenticate();
      if (isAuthenticated) {
        await prefs.setBool('isBiometricEnabled', true);
        isBiometricEnabled.value = true;
        Get.snackbar(
          '177'.tr,
          '178'.tr,
          backgroundColor: AppTheme.primaryColor,
          colorText: Colors.white,
          duration: const Duration(seconds: 5),
        );
      }
    } else {
      await prefs.setBool('isBiometricEnabled', false);
      await prefs.remove('savedEmail');
      await prefs.remove('savedPassword');
      isBiometricEnabled.value = false;
    }
  }

  void toggleTheme(bool value) {
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
    isDarkMode.value = value;
  }

  // --- تم التعديل هنا ---
  // تم حذف سطر التوجيه من هنا لمنع حدوث السباق مع AuthController
  Future<void> signOut() async {
    await supabase.auth.signOut();
    // AuthController سيتولى عملية التوجيه تلقائيًا
  }
  // --------------------
}