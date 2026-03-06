import 'package:get/get.dart';
import 'package:skin_fungus_ui_only/controllers/home_screen_controller.dart';
import 'package:skin_fungus_ui_only/controllers/profile_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeScreenController());
    Get.lazyPut(() => ProfileController());
  }
}