import 'dart:convert';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:flutter_gemini/flutter_gemini.dart';

import '../models/model_food.dart';

class FoodService {
  final String _apiKey = 'YOUR API KEY';

  FoodService() {
    if (_apiKey.isEmpty) {
      throw Exception('Google AI API key not found in environment variables');
    }
    Gemini.init(apiKey: _apiKey);
  }

  Future<Either<String, FoodItem>> detectFoodAndCalories(File imageFile) async {
    try {
      if (!imageFile.existsSync()) {
        return Left('File not found: ${imageFile.path}');
      }

      final response = await Gemini.instance.textAndImage(
        text:
            'Analisis gambar ini dan identifikasi makanannya. '
            'Perkirakan kalori, protein, karbohidrat, dan lemaknya. '
            'Berikan hanya respons JSON valid dengan format berikut (tanpa teks tambahan, tanpa tanda ```): '
            '{"name": "food name", "calories": 100, "protein": 10, "carbs": 20, "fat": 5}',
        images: [imageFile.readAsBytesSync()],
      );

      final output = response?.output;
      if (output == null || output.isEmpty) {
        return Left('No response output from Gemini API');
      }

      final cleanText = output
          .replaceAll(RegExp(r"```json"), "")
          .replaceAll(RegExp(r"```"), "")
          .trim();

      final foodData = jsonDecode(cleanText);

      return Right(
        FoodItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: foodData['name'],
          calories: foodData['calories'].toDouble(),
          protein: foodData['protein'].toDouble(),
          carbs: foodData['carbs'].toDouble(),
          fat: foodData['fat'].toDouble(),
          quantity: 100.0,
          timestamp: DateTime.now(),
        ),
      );
    } catch (e) {
      return Left('Failed to detect food: ${e.toString()}');
    }
  }
}
