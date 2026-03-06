import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skin_fungus_ui_only/controllers/home_screen_controller.dart';
import 'package:dotted_border/dotted_border.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeScreenController>();
    final theme = Theme.of(context);

    return Obx(() {
      if (controller.isLoading.value) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: theme.colorScheme.primary),
              const SizedBox(height: 16),
              Text('134'.tr, style: theme.textTheme.bodyMedium), // 'جاري تحضير الصورة...'
            ],
          ),
        );
      }

      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              Text(
                '104'.tr, // 'كاشف الفطريات الجلدية'
                style: theme.textTheme.displayMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                '135'.tr, // 'قم بتصوير أو رفع صورة المنطقة المصابة للحصول على تشخيص فوري'
                style: theme.textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 64),
              ImageUploadWidget(
                onTapGallery: controller.pickImageFromGallery,
                onTapCamera: controller.pickImageFromCamera,
              ),
              const Spacer(flex: 3),
              _buildWarningCard(context),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildWarningCard(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.error.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            Icons.warning_amber_outlined,
            color: theme.colorScheme.error,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '136'.tr, // 'تنبيه: هذا التطبيق مخصص للاستخدام الإرشادي فقط ولا يغني عن استشارة الطبيب المختص'
              style: theme.textTheme.labelSmall
                  ?.copyWith(color: theme.colorScheme.error),
            ),
          ),
        ],
      ),
    );
  }
}

class ImageUploadWidget extends StatefulWidget {
  final VoidCallback onTapGallery;
  final VoidCallback onTapCamera;

  const ImageUploadWidget({
    super.key,
    required this.onTapGallery,
    required this.onTapCamera,
  });

  @override
  _ImageUploadWidgetState createState() => _ImageUploadWidgetState();
}

class _ImageUploadWidgetState extends State<ImageUploadWidget> {
  bool _isHovering = false;

  void _onHover(bool isHovering) {
    setState(() {
      _isHovering = isHovering;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return MouseRegion(
      onEnter: (_) => _onHover(true),
      onExit: (_) => _onHover(false),
      child: GestureDetector(
        onTapDown: (_) => _onHover(true),
        onTapUp: (_) => _onHover(false),
        onTapCancel: () => _onHover(false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: _isHovering
              ? (Matrix4.identity()..scale(1.03))
              : Matrix4.identity(),
          child: DottedBorder(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              decoration: BoxDecoration(
                color: _isHovering
                    ? theme.colorScheme.primary.withOpacity(0.08)
                    : theme.colorScheme.primary.withOpacity(0.03),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.cloud_upload_outlined,
                    size: 50,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '137'.tr, // 'ارفع صورة لتحليلها'
                    style: theme.textTheme.bodyLarge
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '138'.tr, // 'يدعم صيغ JPG, PNG'
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 32),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: widget.onTapGallery,
                          icon: const Icon(Icons.photo_library_outlined),
                          label: Text('139'.tr), // 'المعرض'
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: widget.onTapCamera,
                          icon: const Icon(Icons.camera_alt_outlined),
                          label: Text('140'.tr), // 'الكاميرا'
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}