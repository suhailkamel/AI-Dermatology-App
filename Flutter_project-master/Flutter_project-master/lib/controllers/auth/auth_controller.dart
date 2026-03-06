import 'dart:async';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:skin_fungus_ui_only/core/constant/route.dart';
import 'package:skin_fungus_ui_only/core/services/services.dart';

class AuthController extends GetxController {
  final SupabaseClient supabase = Supabase.instance.client;
  final Myservices myservices = Get.find();
  StreamSubscription? _authSub;
  var isNavigating = false;

  @override
  void onReady() {
    super.onReady();
    Future.delayed(Duration.zero, () {
      _authSub = supabase.auth.onAuthStateChange.listen(
        (data) {
          final Session? session = data.session;
          _handleAuthState(session);
        },
        onError: (error) {
          _handleAuthState(null);
        },
      );
    });
  }

  void _handleAuthState(Session? session) {
    if (isNavigating) return;
    isNavigating = true;

    final currentRoute = Get.currentRoute;

    if (session != null) {
      // --- تم التعديل هنا ---
      // أضفنا شرطًا جديدًا: لا تقم بالتوجيه إلى الصفحة الرئيسية
      // إذا كان المستخدم لا يزال في صفحة التحقق من الرمز.
      if (currentRoute != AppRoute.verfiycodesingup) {
        myservices.sharedPreferences.setString("id", session.user.id);
        myservices.sharedPreferences.setString("email", session.user.email ?? '');
        myservices.sharedPreferences.setString("step", "2");
        Get.offAllNamed(AppRoute.home);
      }
      // --------------------
    } else {
      // المستخدم ليس مسجل دخوله
      // لا تقم بالتوجيه إلى صفحة الدخول إذا كان المستخدم في إحدى صفحات عملية التسجيل
      if (currentRoute != AppRoute.singup &&
          currentRoute != AppRoute.verfiycodesingup &&
          currentRoute != AppRoute.Successsingup) {
        Get.offAllNamed(AppRoute.login);
      }
    }
    
    Future.delayed(const Duration(seconds: 1), () => isNavigating = false);
  }

  @override
  void onClose() {
    _authSub?.cancel();
    super.onClose();
  }
}