// ignore_for_file: avoid_print

import 'dart:io';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:skin_fungus_ui_only/core/constant/route.dart';

class AnalysisController extends GetxController {
  var progress = 0.0.obs;
  var currentStep = 0.obs;

  final File imageFile;

  // NEW: The constructor now requires the imageFile.
  AnalysisController(this.imageFile);

  @override
  void onInit() {
    super.onInit();
    // The imageFile is now available immediately.
    startRealAnalysis();
  }

  void startRealAnalysis() async {
    try {
      // Step 1: Update UI to show analysis has started
      progress.value = 30.0;
      currentStep.value = 1;

      // Step 2: Call the server to get the prediction
      final result = await _uploadImageAndGetPrediction(imageFile);

      // Step 3: Update UI to show pattern matching is happening
      progress.value = 70.0;
      currentStep.value = 2;
      await Future.delayed(
        Duration(milliseconds: 500),
      ); // Small delay for effect

      if (result != null) {
        // Step 4: Finalize progress and navigate to results
        progress.value = 100.0;
        currentStep.value = 3;
        await Future.delayed(
          Duration(milliseconds: 800),
        ); // Small delay for effect

        // Navigate to the result screen, passing the image and the prediction data
        Get.offNamed(
          AppRoute.result,
          arguments: {'imageFile': imageFile, 'predictionData': result},
        );
      } else {
        // Handle error if prediction fails
        Get.back(); // Go back to the home screen
        Get.snackbar(
          'Analysis Failed',
          'Could not get a prediction from the server.',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      print("Error in startRealAnalysis: $e");
      Get.back();
      Get.snackbar(
        'Error',
        'An unexpected error occurred during analysis.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<Map<String, dynamic>?> _uploadImageAndGetPrediction(
    File imageFile,
  ) async {
    const String serverIp = '192.168.8.132';
    final uri = Uri.parse('http://$serverIp:8000/predict');

    print('Sending request to $uri');

    try {
      final request = http.MultipartRequest('POST', uri);
      request.files.add(
        await http.MultipartFile.fromPath('file', imageFile.path),
      );
      final streamedResponse = await request.send();

      if (streamedResponse.statusCode == 200) {
        final response = await http.Response.fromStream(streamedResponse);
        return json.decode(response.body);
      } else {
        print('Error: Server returned status ${streamedResponse.statusCode}');
        return null;
      }
    } catch (e) {
      print('An error occurred: $e');
      return null;
    }
  }
}
