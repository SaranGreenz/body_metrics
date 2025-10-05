import '../models/user_data.dart';

class BodyMetrics {
  /// Calculate BMI
  static double calculateBMI(UserData user) {
    final heightM = user.heightCm / 100;
    return user.weightKg / (heightM * heightM);
  }

  /// Get BMI Category
  static String bmiCategory(double bmi) {
    if (bmi < 18.5) return "Underweight";
    if (bmi < 25) return "Normal weight";
    if (bmi < 30) return "Overweight";
    return "Obese";
  }

  /// Calculate Basal Metabolic Rate (BMR) using Mifflin-St Jeor
  static double calculateBMR(UserData user) {
    if (user.gender == Gender.male) {
      return 10 * user.weightKg + 6.25 * user.heightCm - 5 * user.age + 5;
    } else {
      return 10 * user.weightKg + 6.25 * user.heightCm - 5 * user.age - 161;
    }
  }

  /// Calculate Total Daily Energy Expenditure (TDEE)
  static double calculateTDEE(UserData user) {
    return calculateBMR(user) * user.activityFactor;
  }

  /// Suggest calorie intake based on goal: lose, gain, maintain
  static double calorieGoal(UserData user, String goal) {
    final tdee = calculateTDEE(user);
    if (goal == "lose") {
      return (tdee - 500).roundToDouble(); // deficit
    } else if (goal == "gain") {
       return (tdee + 500).roundToDouble(); // surplus
    } else {
      return tdee; // maintain
    }
  }
}
