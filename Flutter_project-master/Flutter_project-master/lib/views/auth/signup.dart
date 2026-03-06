import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skin_fungus_ui_only/controllers/LocaleController.dart';
import 'package:skin_fungus_ui_only/controllers/auth/signup_controller.dart';
import 'package:skin_fungus_ui_only/core/class/handlingdata.dart';
import 'package:skin_fungus_ui_only/core/constant/images.dart';
import 'package:skin_fungus_ui_only/core/functions/alerexit.dart';
import 'package:skin_fungus_ui_only/core/functions/validinput.dart';


class Singup extends StatelessWidget {
  const Singup({super.key});

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => SignupControllerimp());
    final theme = Theme.of(context);
    final LocaleController localeController = Get.find();
    
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: GetBuilder<SignupControllerimp>(
        builder: (controller) => Handlingdatarequest(
          statusRequest: controller.statusRequest,
          widget: WillPopScope(
            onWillPop: alerExitApp,
            child: Stack(
              children: [
                // المحتوى الرئيسي للصفحة
                _buildHeader(context),
                _buildFormCard(context, controller),
                
                // أيقونة تغيير اللغة في الزاوية العلوية
                Positioned(
                  top: 40,
                  right: 16,
                  child: SafeArea(
                    child: IconButton(
                      onPressed: () {
                        localeController.toggleLang();
                      },
                      icon: const Icon(
                        Icons.language,
                        color: Colors.white,
                        size: 28,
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
          '117'.tr, // 'إنشاء حساب'
          style: Theme.of(context)
              .textTheme
              .displayLarge
              ?.copyWith(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildFormCard(BuildContext context, SignupControllerimp controller) {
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
                  '118'.tr, // 'التسجيل باستخدام جوجل'
                  () => controller.signInWithGoogle(),
                ),
                const SizedBox(height: 20),
                Text('103'.tr, // 'أو'
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: controller.firstName,
                        validator: (val) => validinput(val!, 2, 20, "username"),
                        decoration: _inputDecoration(context, '119'.tr), // 'الاسم الأول'
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextFormField(
                        controller: controller.lastName,
                        validator: (val) => validinput(val!, 2, 20, "username"),
                        decoration: _inputDecoration(context, '120'.tr), // 'الاسم الأخير'
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: controller.email,
                  validator: (val) => validinput(val!, 5, 100, "email"),
                  decoration: _inputDecoration(context, '107'.tr), // 'البريد الإلكتروني'
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),
                Obx(
                  () => TextFormField(
                    controller: controller.password,
                    validator: (val) => validinput(val!, 8, 30, "password"),
                    obscureText: controller.isPasswordHidden.value,
                    decoration:
                        _inputDecoration(context, '108'.tr).copyWith( // 'كلمة المرور'
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.isPasswordHidden.value
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: theme.textTheme.bodySmall?.color,
                        ),
                        onPressed: () => controller.togglePasswordVisibility(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => controller.singup(),
                  style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50)),
                  child: Text('121'.tr), // 'إنشاء الحساب'
                ),
                const SizedBox(height: 16),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text("122".tr, style: theme.textTheme.bodyMedium),
                    TextButton(
                      onPressed: () => controller.goToLogin(),
                      child: Text('105'.tr), // 'تسجيل الدخول'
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