import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skin_fungus_ui_only/controllers/auth/auth_controller.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AuthController(), permanent: true);


    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}