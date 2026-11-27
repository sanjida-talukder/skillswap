import 'package:tflite_flutter/tflite_flutter.dart';

class SkillRecommender {
  Interpreter? _interpreter;

  static const List<String> categories = [
    'Technology & Programming',
    'Creative Design',
    'Communication & Languages',
    'Business & Entrepreneurship',
  ];

  Future<void> loadModel() async {
    _interpreter ??= await Interpreter.fromAsset(
      'assets/models/skill_recommender.tflite',
    );

  }

  List<double> predictScores({
    required double programming,
    required double design,
    required double communication,
    required double business,
  }) {
    final interpreter = _interpreter;

    if (interpreter == null) {
      throw StateError('Load the TensorFlow Lite model first.');
    }

    final input = [
      [programming, design, communication, business]
    ];

    final output = [
      List<double>.filled(4, 0.0)
    ];

    interpreter.run(input, output);

    return output[0];
  }

  void close() {
    _interpreter?.close();
    _interpreter = null;
  }
}
