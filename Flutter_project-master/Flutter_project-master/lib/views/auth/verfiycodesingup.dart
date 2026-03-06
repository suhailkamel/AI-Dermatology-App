// verfiycodesingup.dart

import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';
import 'package:skin_fungus_ui_only/controllers/auth/verfiycodesingup_controller.dart';
import 'package:skin_fungus_ui_only/core/class/handlingdata.dart';

class Verfiycodesingup extends StatelessWidget {
  const Verfiycodesingup({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Verfiycodesingupcontrollerimp());
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: GetBuilder<Verfiycodesingupcontrollerimp>(
        builder:
            (controller) => Handlingdatarequest(
              statusRequest: controller.statusRequest,
              widget: Stack(
                children: [
                  _buildHeader(context),
                  _buildFormCard(context, controller),
                ],
              ),
            ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.4,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withOpacity(0.9),
      ),
      child: Center(
        child: Text(
          '125'.tr, // 'التحقق من الرمز'
          style: Theme.of(
            context,
          ).textTheme.displayLarge?.copyWith(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildFormCard(
    BuildContext context,
    Verfiycodesingupcontrollerimp controller,
  ) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.only(top: 150, left: 10, right: 10),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 35),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 15,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '126'.tr, // 'تحقق من بريدك الإلكتروني'
                style: theme.textTheme.displayMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                '127'
                    .tr, // 'لقد أرسلنا رمز تحقق مكون من 6 أرقام إلى عنوان بريدك الإلكتروني.'
                style: theme.textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              Directionality(
                textDirection: TextDirection.ltr,
                child: OtpTextField(
                  numberOfFields: 6,
                  borderColor: theme.colorScheme.primary,
                  focusedBorderColor: theme.colorScheme.primary,
                  fieldWidth: 45,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  showFieldAsBox: true,
                  borderRadius: BorderRadius.circular(12),
                  textStyle: theme.textTheme.displayMedium,
                  onSubmit: (String verificationCode) {
                   controller.gotosuccesssingup(verificationCode);
                  },
                ),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "128".tr,
                    style: theme.textTheme.bodyMedium,
                  ), // 'لم تستلم الرمز؟'
                  TextButton(
                    onPressed: () {
                      controller.resendCode();
                    },
                    child: Text('129'.tr), // 'إعادة الإرسال'
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
