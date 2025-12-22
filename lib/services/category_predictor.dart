import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

class CategoryPredictor {
  static late Interpreter _interpreter;

  static Map<String, int> _wordToIndex = {};
  static int _vocabSize = 0;

  static Map<int, String> _labelMap = {};
  static bool _initialized = false;

  static Future<void> initialize() async {
    if (_initialized) return;

    _interpreter = await Interpreter.fromAsset(
      'assets/ml/notes_classifier.tflite',
    );

    final vocabJson = json.decode(
      await rootBundle.loadString('assets/ml/vocab.json'),
    );
    final labelMapJson = json.decode(
      await rootBundle.loadString('assets/ml/label_map.json'),
    );

    _wordToIndex = Map<String, int>.from(vocabJson["word_to_index"]);
    _vocabSize = vocabJson["dim"];

    _labelMap = {};
    labelMapJson.forEach((key, value) {
      _labelMap[int.parse(key)] = value;
    });

    _initialized = true;
  }

  static List<double> _vectorizeText(String text) {
    final vector = List<double>.filled(_vocabSize, 0.0);

    final words = text.toLowerCase().split(RegExp(r'[^a-zA-Z]+'));

    for (final w in words) {
      if (_wordToIndex.containsKey(w)) {
        final idx = _wordToIndex[w]!;
        if (idx < _vocabSize) {
          vector[idx] = 1.0;
        }
      }
    }

    return vector;
  }

  static Future<String> predictCategory(String title, String? content) async {
    await initialize();

    final text = '$title ${content ?? ""}';

    final inputVector = _vectorizeText(text);
    final input = [inputVector];

    final output = List.filled(1 * 5, 0.0).reshape([1, 5]);

    _interpreter.run(input, output);

    int maxIndex = 0;
    double maxValue = output[0][0];

    for (int i = 1; i < 5; i++) {
      if (output[0][i] > maxValue) {
        maxValue = output[0][i];
        maxIndex = i;
      }
    }

    return _labelMap[maxIndex] ?? "Personal";
  }
}
