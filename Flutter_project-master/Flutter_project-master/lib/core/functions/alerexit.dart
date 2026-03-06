import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<bool>alerExitApp(){
   Get.defaultDialog(
    title: "35".tr,
    middleText: "36".tr,
    actions: [
      ElevatedButton(onPressed: (){
        exit(0);
      }
      , child: Text("6".tr)),
      ElevatedButton(onPressed: (){
        Get.back();
      },
       child: Text("37".tr))
    ]
    
  );
  return Future.value(true);
}