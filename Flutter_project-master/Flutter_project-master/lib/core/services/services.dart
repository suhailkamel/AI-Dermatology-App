import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';


class Myservices extends GetxService{
  late SharedPreferences sharedPreferences;
  Future <Myservices> init() async{
    sharedPreferences=await SharedPreferences.getInstance();
    return this;

  }
}

initalServices() async{
  await Get.putAsync(()=>Myservices().init());
  }
