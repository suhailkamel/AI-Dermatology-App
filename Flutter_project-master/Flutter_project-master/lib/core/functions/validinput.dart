import 'package:get/get.dart';

String? validinput(String val, int min, int max, String type) {
  
  if (type == "username") {
    if (!GetUtils.isUsername(val)) {
      // رسالة الخطأ في حال كان اسم المستخدم غير صالح
      return "اسم المستخدم غير صالح";
    }
  }

  if (type == "email") {
    if (!GetUtils.isEmail(val)) {
      // رسالة الخطأ في حال كان البريد الإلكتروني غير صالح
      return "البريد الإلكتروني الذي أدخلته غير صالح";
    }
  }

  if (type == "phone") {
    if (!GetUtils.isPhoneNumber(val)) {
      // رسالة الخطأ في حال كان رقم الهاتف غير صالح
      return "رقم الهاتف الذي أدخلته غير صالح";
    }
  }

  if (val.isEmpty) {
    // رسالة الخطأ في حال كان الحقل فارغاً
    return "لا يمكن أن يكون هذا الحقل فارغاً";
  }

  if (val.length < min) {
    // رسالة الخطأ في حال كان النص أقصر من المطلوب
    return "يجب أن يكون الإدخال أطول من $min حروف";
  }

  if (val.length > max) {
    // رسالة الخطأ في حال كان النص أطول من المطلوب
    return "يجب أن يكون الإدخال أقصر من $max حروف";
  }

  // إذا مرت جميع عمليات التحقق بنجاح، لا نرجع أي خطأ
  return null;
}
