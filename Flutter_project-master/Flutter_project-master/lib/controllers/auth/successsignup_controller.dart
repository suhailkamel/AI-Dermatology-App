import 'dart:async';
import 'package:get/get.dart';
import 'package:skin_fungus_ui_only/core/constant/route.dart';

abstract class SuccesssingupController extends GetxController {
  gotologin();
}

class SuccesssingupControllerimp extends SuccesssingupController {

  @override
  void onInit() {
    Timer(const Duration(seconds: 3), () {
      gotologin();
    });
    super.onInit();
  }

  @override
  gotologin() {
   
    Get.offAllNamed(AppRoute.login);
  }
}
