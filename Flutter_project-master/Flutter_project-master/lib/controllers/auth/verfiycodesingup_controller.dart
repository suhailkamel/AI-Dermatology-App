// controllers/auth/verfiycodesingup_controller.dart

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:get/get.dart';
import 'package:skin_fungus_ui_only/core/class/StatusRequest.dart';
import 'package:skin_fungus_ui_only/core/constant/route.dart';

abstract class Verfiycodesingupcontroller extends GetxController {
  gotosuccesssingup(String verfiycodesignup);
  resendCode();
}

class Verfiycodesingupcontrollerimp extends Verfiycodesingupcontroller {
  String? email;
  StatusRequest statusRequest = StatusRequest.none;

  final SupabaseClient supabase = Supabase.instance.client;

  @override
  void onInit() {
    email = Get.arguments['email'];
    super.onInit();
  }

  // --- تم التعديل على هذه الدالة بالكامل ---
  @override
  gotosuccesssingup(verfiycodesignup) async {
    if (verfiycodesignup.length < 6) {
      return;
    }

    statusRequest = StatusRequest.loading;
    update();
    try {
      final AuthResponse res = await supabase.auth.verifyOTP(
        email: email!,
        token: verfiycodesignup,
        type: OtpType.signup,
      );

      // إذا كانت الجلسة موجودة، فهذا يعني أن التحقق نجح
      if (res.session != null) {
        // نقوم بتسجيل الخروج فورًا لمنع AuthController من التوجيه للصفحة الرئيسية
        await supabase.auth.signOut();
        
        // الآن نوجه المستخدم إلى صفحة النجاح كما هو مطلوب
        Get.offAllNamed(AppRoute.Successsingup);

      } else {
        // إذا لم تكن هناك جلسة، فالرمز خاطئ
        Get.defaultDialog(
          title: "102".tr, // 'تنبيه'
          middleText: "130".tr, // 'رمز التحقق الذي أدخلته غير صحيح.'
        );
        statusRequest = StatusRequest.failure;
      }
    } on AuthException catch (e) {
      Get.defaultDialog(
        title: "100".tr, // 'خطأ'
        middleText: e.message,
      );
      statusRequest = StatusRequest.failure;
    } catch (e) {
      Get.defaultDialog(
        title: "100".tr, // 'خطأ'
        middleText: "116".tr.replaceAll('@error', e.toString()),
      );
      statusRequest = StatusRequest.failure;
    }
    update();
  }
  // ------------------------------------

  @override
  Future<void> resendCode() async {
    statusRequest = StatusRequest.loading;
    update();
    try {
      await supabase.auth.resend(
        type: OtpType.signup,
        email: email!,
      );
      Get.snackbar("101".tr, "131".tr); // 'نجاح', 'تم إرسال رمز تحقق جديد...'
      statusRequest = StatusRequest.none;
    } on AuthException catch (e) {
      Get.defaultDialog(title: "100".tr, middleText: e.message);
      statusRequest = StatusRequest.failure;
    } catch (e) {
      Get.defaultDialog(
          title: "100".tr, middleText: "116".tr.replaceAll('@error', e.toString()));
      statusRequest = StatusRequest.failure;
    }
    update();
  }
}