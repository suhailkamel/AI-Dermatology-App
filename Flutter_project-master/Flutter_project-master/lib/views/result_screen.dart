import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:skin_fungus_ui_only/core/constant/route.dart';
import 'package:path/path.dart' as path;

class ResultScreen extends StatefulWidget {
  @override
  _ResultScreenState createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  bool _isSaving = false;
  bool _showIncorrectOptions = false;
  String? _selectedFungusClass;

  final List<String> fungusClasses = ['H1', 'H2', 'H3', 'H4', 'H6'];

  Future<void> _saveFeedback({
    required File imageFile,
    required String predictedDiagnosis,
    required double confidence,
    required bool isCorrect,
    String? correctedDiagnosis,
  }) async {
    if (!isCorrect && correctedDiagnosis == null) {
      Get.snackbar('100'.tr, '151'.tr, // 'خطأ', 'الرجاء تحديد التشخيص الصحيح من القائمة.'
          backgroundColor: Theme.of(context).colorScheme.error,
          colorText: Colors.white);
      return;
    }

    setState(() => _isSaving = true);

    try {
      final supabase = Supabase.instance.client;
      final user = supabase.auth.currentUser;
      if (user == null) throw '152'.tr; // 'المستخدم غير مسجل دخوله'

      final fileExtension = path.extension(imageFile.path);
      final fileName = '${DateTime.now().millisecondsSinceEpoch}$fileExtension';
      final filePath = '${user.id}/$fileName';

      await supabase.storage.from('diagnosis_images').upload(filePath, imageFile);
      final imageUrl =
          supabase.storage.from('diagnosis_images').getPublicUrl(filePath);

      await supabase.from('diagnosis_feedback').insert({
        'user_id': user.id,
        'image_url': imageUrl,
        'predicted_diagnosis': predictedDiagnosis,
        'confidence': confidence,
        'is_correct': isCorrect,
        'corrected_diagnosis': correctedDiagnosis,
      });

      if (mounted) {
        Get.snackbar('153'.tr, '154'.tr, // 'تم الحفظ بنجاح', 'شكراً لك، تم حفظ تقييمك.'
            backgroundColor: Colors.green, colorText: Colors.white);
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) Get.offAllNamed(AppRoute.home);
        });
      }
    } catch (error) {
      if (mounted) {
        Get.snackbar('100'.tr, '116'.tr.replaceAll('@error', error.toString()), // 'خطأ', 'حدث خطأ أثناء الحفظ: @error'
            backgroundColor: Theme.of(context).colorScheme.error,
            colorText: Colors.white);
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final Map<String, dynamic>? arguments =
        Get.arguments as Map<String, dynamic>?;
    if (arguments == null) {
      return Scaffold(body: Center(child: Text("155".tr))); // 'خطأ: لا توجد بيانات.'
    }

    final File imageFile = arguments['imageFile'];
    final Map<String, dynamic> predictionData = arguments['predictionData'];
    final String diagnosis = predictionData['prediction'];
    final double confidence = predictionData['confidence'];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              Text('156'.tr, // 'نتائج التحليل'
                  style: theme.textTheme.displayMedium,
                  textAlign: TextAlign.center),
              const SizedBox(height: 32),
              Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                      image: FileImage(imageFile), fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 24),
              _buildDiagnosisCard(context, diagnosis, confidence),
              const SizedBox(height: 24),
              _buildFeedbackSection(context, imageFile, diagnosis, confidence),
              const SizedBox(height: 32),
              OutlinedButton.icon(
                onPressed: _isSaving ? null : () => Get.offAllNamed(AppRoute.home),
                icon: const Icon(Icons.refresh),
                label: Text('157'.tr), // 'تحليل صورة جديدة'
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeedbackSection(BuildContext context, File imageFile,
      String diagnosis, double confidence) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('158'.tr, // 'هل التشخيص الذي تم توقعه صحيح؟'
              style: theme.textTheme.bodyLarge, textAlign: TextAlign.center),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _isSaving
                      ? null
                      : () {
                          setState(() {
                            _showIncorrectOptions = true;
                          });
                        },
                  icon: const Icon(Icons.close_rounded),
                  label: Text('159'.tr), // 'غير صحيح'
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _isSaving
                      ? null
                      : () => _saveFeedback(
                            imageFile: imageFile,
                            predictedDiagnosis: diagnosis,
                            confidence: confidence,
                            isCorrect: true,
                          ),
                  icon: const Icon(Icons.check_rounded),
                  label: Text('160'.tr), // 'صحيح'
                ),
              ),
            ],
          ),
          if (_showIncorrectOptions)
            _buildIncorrectOptions(context, imageFile, diagnosis, confidence),
        ],
      ),
    );
  }

  Widget _buildIncorrectOptions(BuildContext context, File imageFile,
      String diagnosis, double confidence) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: theme.colorScheme.error.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline,
                    color: theme.colorScheme.error, size: 20),
                const SizedBox(width: 8),
                Text('161'.tr, // 'الرجاء تحديد التشخيص الصحيح'
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: theme.colorScheme.error)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...fungusClasses.map((fungusClass) {
            return RadioListTile<String>(
              title: Text(fungusClass, style: theme.textTheme.bodyLarge),
              value: fungusClass,
              groupValue: _selectedFungusClass,
              onChanged: (String? value) {
                setState(() {
                  _selectedFungusClass = value;
                });
              },
              activeColor: theme.colorScheme.primary,
            );
          }).toList(),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: (_isSaving || _selectedFungusClass == null)
                ? null
                : () => _saveFeedback(
                      imageFile: imageFile,
                      predictedDiagnosis: diagnosis,
                      confidence: confidence,
                      isCorrect: false,
                      correctedDiagnosis: _selectedFungusClass,
                    ),
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.error,
              foregroundColor: Colors.white,
            ),
            child: _isSaving
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                        color: Colors.white, strokeWidth: 3))
                : Text('162'.tr), // 'تأكيد وحفظ'
          ),
        ],
      ),
    );
  }

  Widget _buildDiagnosisCard(
      BuildContext context, String diagnosis, double confidence) {
    final theme = Theme.of(context);
    String severityText = '163'.tr; // 'منخفضة'
    Color severityColor = Colors.green;
    if (confidence > 0.75) {
      severityText = '164'.tr; // 'مرتفعة'
      severityColor = theme.colorScheme.error;
    } else if (confidence > 0.5) {
      severityText = '165'.tr; // 'متوسطة'
      severityColor = Colors.orange.shade700;
    }
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: severityColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: severityColor.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                    color: severityColor,
                    borderRadius: BorderRadius.circular(4)),
                child: Text(severityText,
                    style: theme.textTheme.labelSmall
                        ?.copyWith(color: Colors.white, fontWeight: FontWeight.w600)),
              ),
              const Spacer(),
              Text('166'.tr, // 'التشخيص'
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 8),
          Text(diagnosis,
              style: theme.textTheme.displaySmall, textAlign: TextAlign.right),
          const SizedBox(height: 8),
          Text('167'.tr.replaceAll('@confidence', (confidence * 100).toStringAsFixed(0)), // 'دقة التشخيص: @confidence%'
              style: theme.textTheme.bodySmall, textAlign: TextAlign.right),
        ],
      ),
    );
  }
}