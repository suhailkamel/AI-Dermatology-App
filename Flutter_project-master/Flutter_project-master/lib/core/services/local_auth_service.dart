import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

/// A service class to handle all biometric (fingerprint, face) authentication logic.
/// هذا الكلاس يحتوي على كل الدوال اللازمة للتعامل مع المصادقة الحيوية
class LocalAuthService {
  // An instance of the local authentication plugin.
  // نسخة من إضافة المصادقة المحلية
  static final _auth = LocalAuthentication();

  /// Checks if the device is capable of biometric authentication.
  /// هذه الدالة تتحقق من أن الجهاز يدعم المصادقة بالبصمة أو الوجه
  static Future<bool> canAuthenticate() async {
    // Checks for biometric hardware and if it's supported by the OS.
    // يتأكد من وجود العتاد اللازم وأن نظام التشغيل يدعمه
    return await _auth.canCheckBiometrics && await _auth.isDeviceSupported();
  }

  /// Triggers the biometric authentication prompt.
  /// هذه الدالة تطلق نافذة طلب المصادقة (نافذة البصمة)
  static Future<bool> authenticate() async {
    try {
      // First, check if authentication is even possible.
      // أولاً، نتأكد من أن المصادقة ممكنة على الجهاز
      if (!await canAuthenticate()) {
        return false;
      }

      // If possible, show the authentication dialog.
      // إذا كانت ممكنة، نعرض نافذة المصادقة للمستخدم
      return await _auth.authenticate(
        localizedReason: 'Scan your fingerprint to login', // الرسالة التي تظهر للمستخدم
        options: const AuthenticationOptions(
          useErrorDialogs: true, // إظهار نوافذ خطأ تلقائية
          stickyAuth: true,      // إبقاء نافذة المصادقة ظاهرة حتى لو خرج المستخدم من التطبيق وعاد
        ),
      );
    } on PlatformException catch (e) {
      // Handle any platform-specific errors.
      // للتعامل مع أي أخطاء قد تحدث من نظام التشغيل
      print('Error during authentication: $e');
      return false;
    }
  }
}
