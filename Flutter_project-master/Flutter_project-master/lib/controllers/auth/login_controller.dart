// controllers/auth/login_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:skin_fungus_ui_only/core/class/StatusRequest.dart';
import 'package:skin_fungus_ui_only/core/constant/route.dart';
import 'package:skin_fungus_ui_only/core/services/local_auth_service.dart';
import 'package:skin_fungus_ui_only/core/services/services.dart';

abstract class LoginController extends GetxController {
  login();
  signInWithGoogle();
  goToSignUp();
  loginWithBiometrics();
}

class LoginControllerimp extends LoginController {
  late TextEditingController email;
  late TextEditingController password;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  RxBool isPasswordHidden = true.obs;

  StatusRequest statusRequest = StatusRequest.none;
  Myservices myservices = Get.find();
  final SupabaseClient supabase = Supabase.instance.client;

  var isBiometricAvailable = false.obs;

  @override
  void onInit() {
    email = TextEditingController();
    password = TextEditingController();
    checkBiometricAvailability();
    super.onInit();
  }

  Future<void> checkBiometricAvailability() async {
    final prefs = await SharedPreferences.getInstance();
    isBiometricAvailable.value = prefs.getBool('isBiometricEnabled') ?? false;
  }

  @override
  Future<void> loginWithBiometrics() async {
    final isAuthenticated = await LocalAuthService.authenticate();
    if (isAuthenticated) {
      final prefs = await SharedPreferences.getInstance();
      final savedEmail = prefs.getString('savedEmail');
      final savedPassword = prefs.getString('savedPassword');

      if (savedEmail != null && savedPassword != null) {
        email.text = savedEmail;
        password.text = savedPassword;
        login();
      } else {
        Get.snackbar(
          '113'.tr, // 'بيانات غير موجودة'
          '114'.tr, // 'الرجاء تسجيل الدخول يدوياً أولاً لتفعيل هذه الميزة.'
        );
      }
    }
  }

  @override
  Future<void> login() async {
    if (formstate.currentState!.validate()) {
      final String emailValue = email.text.trim();
      final String passwordValue = password.text.trim();

      statusRequest = StatusRequest.loading;
      update();
      try {
        final AuthResponse res = await supabase.auth.signInWithPassword(
          email: emailValue,
          password: passwordValue,
        );

        if (res.session != null) {
          final prefs = await SharedPreferences.getInstance();
          if (prefs.getBool('isBiometricEnabled') == true) {
            await prefs.setString('savedEmail', emailValue);
            await prefs.setString('savedPassword', passwordValue);
          }
          statusRequest = StatusRequest.success;
        } else {
          Get.defaultDialog(
              title: "100".tr, // 'خطأ'
              middleText: "115".tr); // 'البريد الإلكتروني أو كلمة المرور غير صحيحة.'
          statusRequest = StatusRequest.failure;
        }
      } on AuthException catch (e) {
        Get.defaultDialog(title: "100".tr, middleText: e.message); // 'خطأ'
        statusRequest = StatusRequest.failure;
      } catch (e) {
        Get.defaultDialog(
            title: "100".tr, // 'خطأ'
            middleText: '116'.tr.replaceAll('@error', e.toString())); // 'حدث خطأ غير متوقع: @error'
        statusRequest = StatusRequest.failure;
      }
      update();
    }
  }

  @override
  Future<void> signInWithGoogle() async {
    try {
      await supabase.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: 'io.supabase.flutter://login-callback',
      );
    } on AuthException catch (e) {
      Get.defaultDialog(title: "100".tr, middleText: e.message); // 'خطأ'
    } catch (e) {
      Get.defaultDialog(
          title: "100".tr, // 'خطأ'
          middleText: '116'.tr.replaceAll('@error', e.toString())); // 'حدث خطأ غير متوقع: @error'
    }
  }

  @override
  void goToSignUp() {
    Get.offNamed(AppRoute.singup);
  }

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  @override
  void onClose() {
    email.dispose();
    password.dispose();
    super.onClose();
  }
}