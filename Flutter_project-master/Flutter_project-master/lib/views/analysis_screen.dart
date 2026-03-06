import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skin_fungus_ui_only/controllers/analysis_controller.dart';

class AnalysisScreen extends StatelessWidget {
  final AnalysisController controller = Get.find<AnalysisController>();
  AnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 32),
              Text(
                '143'.tr, // 'جاري التحليل'
                style: theme.textTheme.displayMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                '144'.tr, // 'الذكاء الاصطناعي يحلل الصورة...'
                style: theme.textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              Obx(
                () => Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 150,
                      height: 150,
                      child: CircularProgressIndicator(
                        value: controller.progress.value / 100,
                        strokeWidth: 8,
                        backgroundColor: theme.dividerColor,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          theme.colorScheme.primary,
                        ),
                      ),
                    ),
                    Text(
                      '${controller.progress.value.toInt()}%',
                      style: theme.textTheme.displayMedium?.copyWith(
                        color: theme.colorScheme.primary,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Obx(
                () => Column(
                  children: [
                    _buildProgressStep(
                      context,
                      '145'.tr, // 'تحليل الصورة'
                      controller.currentStep.value >= 1,
                      Icons.image_search,
                    ),
                    const SizedBox(height: 16),
                    _buildProgressStep(
                      context,
                      '146'.tr, // 'فحص الأنماط'
                      controller.currentStep.value >= 2,
                      Icons.pattern,
                    ),
                    const SizedBox(height: 16),
                    _buildProgressStep(
                      context,
                      '147'.tr, // 'نتائج التشخيص'
                      controller.currentStep.value >= 3,
                      Icons.assignment_turned_in,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressStep(
      BuildContext context, String title, bool isCompleted, IconData icon) {
    final theme = Theme.of(context);
    final successColor = Colors.green.shade600;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isCompleted
            ? successColor.withOpacity(0.1)
            : theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isCompleted ? successColor : theme.dividerColor,
        ),
      ),
      child: Row(
        children: [
          Icon(
            isCompleted ? Icons.check_circle : icon,
            color: isCompleted ? successColor : theme.textTheme.bodySmall?.color,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: isCompleted
                  ? successColor
                  : theme.textTheme.bodySmall?.color,
              fontWeight: isCompleted ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}