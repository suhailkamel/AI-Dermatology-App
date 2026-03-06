import 'package:flutter/widgets.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/route_manager.dart';
import 'package:skin_fungus_ui_only/core/constant/route.dart';
import 'package:skin_fungus_ui_only/core/services/services.dart';


class Mymiddelware extends GetMiddleware{
  int? get priority=>1;

  Myservices myservices=Get.find();

  @override
  RouteSettings? redirect(String?route){
    if (myservices.sharedPreferences.getString("step") == "2"){
      return RouteSettings(name: AppRoute.home);
    }
   if (myservices.sharedPreferences.getString("step") == "1"){
      return RouteSettings(name: AppRoute.login);
    }
   
    return null;
   
  }


}