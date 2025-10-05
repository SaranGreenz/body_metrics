import 'package:test/test.dart';
import 'package:body_metrics/body_metrics.dart';

void main() {
  group('BodyMetrics Calculations', () {
    final user = UserData(
      weightKg: 70,
      heightCm: 175,
      age: 25,
      gender: Gender.male,
      activityFactor: 1.55,
    );

    test('BMI calculation', () {
      final bmi = BodyMetrics.calculateBMI(user);
      expect(bmi.toStringAsFixed(2), '22.86'); // approx BMI
    });

    test('BMI category', () {
      final bmi = BodyMetrics.calculateBMI(user);
      final category = BodyMetrics.bmiCategory(bmi);
      expect(category, 'Normal weight');
    });

    test('BMR calculation (male)', () {
      final bmr = BodyMetrics.calculateBMR(user);
      expect(bmr.toStringAsFixed(0), '1674'); // approx BMR
    });

    test('TDEE calculation', () {
      final tdee = BodyMetrics.calculateTDEE(user);
      expect(tdee.toStringAsFixed(0), '2594'); // approx TDEE
    });

    test('Calorie goal - lose', () {
      final goal = BodyMetrics.calorieGoal(user, "lose");
      expect(goal.toStringAsFixed(0), '2094'); // approx deficit
    });

    test('Calorie goal - gain', () {
      final goal = BodyMetrics.calorieGoal(user, "gain");
      expect(goal.toStringAsFixed(0), '3094'); // approx surplus
    });
  });
}
