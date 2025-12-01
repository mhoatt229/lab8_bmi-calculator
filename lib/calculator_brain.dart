import 'dart:math';

class CalculatorBrain {
  CalculatorBrain({required this.height, required this.weight});

  final int height;
  final int weight;

  double _bmi = 0;

  String calculateBMI() {
    _bmi = weight / pow(height / 100, 2);
    return _bmi.toStringAsFixed(1);
  }

  String getResult() {
    if (_bmi >= 25) {
      return 'Overweight';
    } else if (_bmi > 18.5) {
      return 'Normal';
    } else {
      return 'Underweight';
    }
  }

  String getInterpretation() {
    if (_bmi >= 25) {
      return 'Bạn có chỉ số cơ thể cao hơn bình thường. Hãy cố gắng tập thể dục nhiều hơn.';
    } else if (_bmi > 18.5) {
      return 'Bạn có chỉ số cơ thể bình thường. Làm tốt lắm!';
    } else {
      return 'Bạn có chỉ số cơ thể thấp hơn bình thường. Bạn có thể ăn nhiều hơn một chút.';
    }
  }
}