import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skin_fungus_ui_only/controllers/LocaleController.dart';
import 'package:skin_fungus_ui_only/controllers/profile_controller.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});
  final ProfileController controller = Get.find<ProfileController>();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('168'.tr), // 'الملف الشخصي'
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              _buildProfileHeader(context),
              const SizedBox(height: 32),
              _buildSettingsCard(
                context,
                children: [
                  _buildSettingsTile(
                    context,
                    icon: Icons.lock_outline,
                    title: '169'.tr, // 'تغيير كلمة المرور'
                    onTap: () {},
                  ),
                  const Divider(height: 1, indent: 56),
                  Obx(
                    () => _buildSettingsTile(
                      context,
                      icon: Icons.fingerprint,
                      title: '170'.tr, // 'تفعيل الدخول بالبصمة'
                      onTap: () {
                        controller.toggleBiometrics(
                            !controller.isBiometricEnabled.value);
                      },
                      trailing: Switch(
                        value: controller.isBiometricEnabled.value,
                        onChanged: (value) {
                          controller.toggleBiometrics(value);
                        },
                        activeColor: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildSettingsCard(
                context,
                children: [
                  // --- تم التعديل هنا لإضافة قائمة تغيير اللغة ---
                  _buildLanguageSelectionTile(context),
                  // ---------------------------------------------
                  const Divider(height: 1, indent: 56),
                  Obx(
                    () => _buildSettingsTile(
                      context,
                      icon: controller.isDarkMode.value
                          ? Icons.light_mode_outlined
                          : Icons.dark_mode_outlined,
                      title: controller.isDarkMode.value
                          ? '172'.tr // 'التغيير للثيم الفاتح'
                          : '173'.tr, // 'التغيير للثيم الداكن'
                      onTap: () {
                        controller.toggleTheme(!controller.isDarkMode.value);
                      },
                      trailing: Switch(
                        value: controller.isDarkMode.value,
                        onChanged: (value) {
                          controller.toggleTheme(value);
                        },
                        activeColor: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildSettingsCard(
                context,
                children: [
                  _buildSettingsTile(
                    context,
                    icon: Icons.logout,
                    title: '174'.tr, // 'تسجيل الخروج'
                    onTap: () => controller.signOut(),
                    iconColor: theme.colorScheme.error,
                    arrowColor: theme.colorScheme.error,
                  ),
                ],
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageSelectionTile(BuildContext context) {
    final LocaleController localeController = Get.find();
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(Icons.language_outlined, color: theme.colorScheme.primary),
      title: Text('171'.tr, style: theme.textTheme.bodyLarge), // 'تغيير اللغة'
      trailing: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: localeController.language?.languageCode,
          items: const [
            DropdownMenuItem(value: 'ar', child: Text('العربية')),
            DropdownMenuItem(value: 'en', child: Text('English')),
          ],
          onChanged: (String? langCode) {
            if (langCode != null) {
              localeController.changeLang(langCode);
            }
          },
        ),
      ),
    );
  }
  // ---------------------------------------

  Widget _buildProfileHeader(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: theme.colorScheme.primary,
          child: const Icon(Icons.person, size: 60, color: Colors.white),
        ),
        const SizedBox(height: 16),
        Obx(
          () => Text(
            controller.userFullName.value,
            style: theme.textTheme.displaySmall,
          ),
        ),
        Obx(
          () => Text(
            controller.user.value?.email ?? '175'.tr, // 'لا يوجد بريد إلكتروني'
            style: theme.textTheme.bodySmall,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsCard(BuildContext context,
      {required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSettingsTile(BuildContext context,
      {required IconData icon,
      required String title,
      required VoidCallback onTap,
      Widget? trailing,
      Color? iconColor,
      Color? arrowColor}) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(icon, color: iconColor ?? theme.colorScheme.primary),
      title: Text(title, style: theme.textTheme.bodyLarge),
      trailing: trailing ??
          Icon(Icons.arrow_forward_ios_rounded,
              size: 18,
              color: arrowColor ?? theme.textTheme.bodySmall?.color),
      onTap: onTap,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}