// controllers/auth/signup_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:skin_fungus_ui_only/core/class/StatusRequest.dart';
import 'package:skin_fungus_ui_only/core/constant/route.dart';

abstract class SignupController extends GetxController {
  singup();
  signInWithGoogle();
  goToLogin();
}

class SignupControllerimp extends SignupController {
  late TextEditingController firstName;
  late TextEditingController lastName;
  late TextEditingController email;
  late TextEditingController password;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  RxBool isPasswordHidden = true.obs;

  StatusRequest statusRequest = StatusRequest.none;
  final SupabaseClient supabase = Supabase.instance.client;

  @override
  void onInit() {
    firstName = TextEditingController();
    lastName = TextEditingController();
    email = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  Future<void> singup() async {
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      try {
        final AuthResponse res = await supabase.auth.signUp(
          email: email.text.trim(),
          password: password.text.trim(),
          data: {
            'first_name': firstName.text.trim(),
            'last_name': lastName.text.trim(),
          },
        );

        if (res.user != null && res.session == null) {
          statusRequest = StatusRequest.success;
          update();
          Get.offNamed(AppRoute.verfiycodesingup, arguments: {
            "email": email.text.trim(),
          });
        } else if (res.session != null) {
          statusRequest = StatusRequest.success;
          update();
        } else {
          Get.defaultDialog(
            title: "100".tr, // 'خطأ'
            middleText:
                "123".tr, // 'لم يتم إنشاء الحساب. قد يكون البريد الإلكتروني مسجلاً بالفعل.'
          );
          statusRequest = StatusRequest.failure;
          update();
        }
      } on AuthException catch (e) {
        Get.defaultDialog(
          title: "124".tr, // 'خطأ في التسجيل'
          middleText: e.message,
        );
        statusRequest = StatusRequest.failure;
        update();
      } catch (e) {
        Get.defaultDialog(
          title: "100".tr, // 'خطأ'
          middleText: "116".tr.replaceAll('@error', e.toString()), // 'حدث خطأ غير متوقع: @error'
        );
        statusRequest = StatusRequest.failure;
        update();
      }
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
          middleText: "116".tr.replaceAll('@error', e.toString())); // 'حدث خطأ غير متوقع: @error'
    }
  }

  @override
  void goToLogin() {
    Get.offNamed(AppRoute.login);
  }

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  @override
  void dispose() {
    firstName.dispose();
    lastName.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }
}