import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skin_fungus_ui_only/controllers/LocaleController.dart';
import 'package:skin_fungus_ui_only/controllers/auth/login_controller.dart';
import 'package:skin_fungus_ui_only/core/class/handlingdata.dart';
import 'package:skin_fungus_ui_only/core/constant/images.dart';
import 'package:skin_fungus_ui_only/core/functions/alerexit.dart';
import 'package:skin_fungus_ui_only/core/functions/validinput.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => LoginControllerimp());
    final theme = Theme.of(context);
    final LocaleController localeController = Get.find();

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: GetBuilder<LoginControllerimp>(
        builder: (controller) => Handlingdatarequest(
          statusRequest: controller.statusRequest,
          widget: WillPopScope(
            onWillPop: alerExitApp,
            child: Stack(
              children: [
                _buildHeader(context),
                _buildFormCard(context, controller),

                // أيقونة تغيير اللغة أعلى يمين بدون AppBar
                SafeArea(
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: IconButton(
                        onPressed: () {
                          localeController.toggleLang();
                        },
                        icon: Icon(
                          Icons.language,
                          color: theme.brightness == Brightness.light
                              ? theme.colorScheme.primary
                              : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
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
          '105'.tr, // 'تسجيل الدخول'
          style: Theme.of(context)
              .textTheme
              .displayLarge
              ?.copyWith(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildFormCard(BuildContext context, LoginControllerimp controller) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.only(top: 150, left: 24, right: 24),
          padding: const EdgeInsets.all(24),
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
          child: Form(
            key: controller.formstate,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildSocialSignInButton(
                  context,
                  '106'.tr, // 'تسجيل الدخول باستخدام جوجل'
                  () => controller.signInWithGoogle(),
                ),
                const SizedBox(height: 20),
                Text('103'.tr, // 'أو'
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium),
                const SizedBox(height: 20),
                TextFormField(
                  controller: controller.email,
                  validator: (val) => validinput(val!, 5, 100, "email"),
                  decoration:
                      _inputDecoration(context, '107'.tr), // 'البريد الإلكتروني'
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),
                Obx(
                  () => TextFormField(
                    controller: controller.password,
                    validator: (val) => validinput(val!, 5, 30, "password"),
                    obscureText: controller.isPasswordHidden.value,
                    decoration:
                        _inputDecoration(context, '108'.tr).copyWith(
                      // 'كلمة المرور'
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.isPasswordHidden.value
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: theme.textTheme.bodySmall?.color,
                        ),
                        onPressed: () =>
                            controller.togglePasswordVisibility(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => controller.login(),
                        child: Text('109'.tr), // 'دخول'
                      ),
                    ),
                    Obx(() {
                      if (controller.isBiometricAvailable.value) {
                        return Row(
                          children: [
                            const SizedBox(width: 15),
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: theme.colorScheme.primary,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    blurRadius: 8,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: IconButton(
                                icon: const Icon(Icons.fingerprint,
                                    color: Colors.white, size: 30),
                                onPressed: () =>
                                    controller.loginWithBiometrics(),
                              ),
                            ),
                          ],
                        );
                      }
                      return const SizedBox.shrink();
                    }),
                  ],
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () {},
                  child: Text('110'.tr), // 'هل نسيت كلمة المرور؟'
                ),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text("111".tr, style: theme.textTheme.bodyMedium),
                    TextButton(
                      onPressed: () => controller.goToSignUp(),
                      child: Text('112'.tr),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(BuildContext context, String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: Theme.of(context).textTheme.bodyMedium,
    );
  }

  Widget _buildSocialSignInButton(
      BuildContext context, String text, VoidCallback onPressed) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Image.asset(AppImagesAssets.Google, height: 20),
      label: Text(text),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
        ),
      ),
    );
  }
}
