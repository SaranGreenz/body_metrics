import 'package:body_metrics/body_metrics.dart';

void main() {
  final user = UserData(
    weightKg: 70,
    heightCm: 175,
    age: 25,
    gender: Gender.male,
    activityFactor: 1.55, // moderately active
  );

  final bmi = BodyMetrics.calculateBMI(user);
  print("BMI: ${bmi.toStringAsFixed(2)} (${BodyMetrics.bmiCategory(bmi)})");

  final tdee = BodyMetrics.calculateTDEE(user);
  print("Maintenance Calories: ${tdee.toStringAsFixed(0)}");

  final goalCalories = BodyMetrics.calorieGoal(user, "lose");
  print("Calories for weight loss: ${goalCalories.toStringAsFixed(0)}");
}
