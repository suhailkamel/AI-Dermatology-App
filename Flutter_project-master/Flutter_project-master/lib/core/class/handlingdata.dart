import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:skin_fungus_ui_only/core/class/StatusRequest.dart';
import 'package:skin_fungus_ui_only/core/constant/images.dart';



class Handlingdata extends StatelessWidget {
  final StatusRequest statusRequest;
  final Widget widget;

  const Handlingdata({super.key,  required this.widget, required this.statusRequest});

  @override
  Widget build(BuildContext context) {
    return 

    statusRequest== StatusRequest.loading?
      Center(child:Lottie.asset(AppImagesAssets.loading)):
     statusRequest== StatusRequest.offlinefailure?
      Center(child: Lottie.asset(AppImagesAssets.offline,width: 300),):
     statusRequest== StatusRequest.serverfailure?
      Center(child: Lottie.asset(AppImagesAssets.server,width: 300,),):
     statusRequest== StatusRequest.failure?
      Center(child: Lottie.asset(AppImagesAssets.nodata,width: 300),):widget;


  
  }
}


class Handlingdatarequest extends StatelessWidget {
  final StatusRequest statusRequest;
  final Widget widget;

  const Handlingdatarequest({super.key,  required this.widget, required this.statusRequest});

  @override
  Widget build(BuildContext context) {
    return 

    statusRequest== StatusRequest.loading?
      Center(child:Lottie.asset(AppImagesAssets.loading)):
     statusRequest== StatusRequest.offlinefailure?
      Center(child: Lottie.asset(AppImagesAssets.offline,width: 300),):
     statusRequest== StatusRequest.serverfailure?
      Center(child: Lottie.asset(AppImagesAssets.server,width: 300,),):widget;


  
  }
}
