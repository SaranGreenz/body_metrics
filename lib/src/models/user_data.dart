enum Gender { male, female }

class UserData {
  final double weightKg; // in kilograms
  final double heightCm; // in centimeters
  final int age;
  final Gender gender;
  final double activityFactor; // 1.2 to 1.9

  UserData({
    required this.weightKg,
    required this.heightCm,
    required this.age,
    required this.gender,
    required this.activityFactor,
  });
}
