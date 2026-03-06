import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skin_fungus_ui_only/core/services/services.dart';

class LocaleController extends GetxController {
  Locale? language;
  Myservices myservices = Get.find();

  void toggleLang() {
    if (Get.locale?.languageCode == 'ar') {
      changeLang('en');
    } else {
      changeLang('ar');
    }
  }
  // --------------------

  void changeLang(String langcode) {
    Locale locale = Locale(langcode);
    myservices.sharedPreferences.setString("lang", langcode);
    Get.updateLocale(locale);
  }

  @override
  void onInit() {
    String? sharedPrefLang = myservices.sharedPreferences.getString("lang");
    if (sharedPrefLang == "ar") {
      language = const Locale("ar");
    } else if (sharedPrefLang == "en") {
      language = const Locale("en");
    } else {
      language = Locale(Get.deviceLocale!.languageCode);
    }
    super.onInit();
  }
}