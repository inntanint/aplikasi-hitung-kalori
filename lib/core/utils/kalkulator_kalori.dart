class CalorieCalculator {
  static int fallbackEstimateCalories({
    required double weight, // in kg
    required double height, // in cm
    required int age,
    required String activityLevel,
    required String gender,
  }) {
    double bmr;
    if (gender == 'Laki-Laki') {
      bmr = 88.362 + (13.397 * weight) + (4.799 * height) - (5.677 * age);
    } else if (gender == 'Perempuan') {
      bmr = 447.593 + (9.247 * weight) + (3.098 * height) - (4.330 * age);
    } else {
      double maleBmr =
          88.362 + (13.397 * weight) + (4.799 * height) - (5.677 * age);
      double femaleBmr =
          447.593 + (9.247 * weight) + (3.098 * height) - (4.330 * age);
      bmr = (maleBmr + femaleBmr) / 2;
    }

    double activityMultiplier = switch (activityLevel) {
      'Tidak Aktif' => 1.2,
      'Ringan' => 1.375,
      'Sedang' => 1.55,
      'Aktif' => 1.725,
      'Sangat Aktif' => 1.9,
      _ => 1.2,
    };

    return (bmr * activityMultiplier).toInt();
  }

  static int calculateCaloriesBasedOnGoal({
    required int maintenanceCalories,
    required String goal,
  }) {
    return switch (goal) {
      'Penurunan Berat Badan' => (maintenanceCalories * 0.8).round(), // 20% deficit
      'Penguatan Otot' => (maintenanceCalories * 1.15).round(), // 15% surplus
      _ => maintenanceCalories,
    };
  }

  static Map<String, int> calculateMacroGoals({
    required int calories,
    required String goal,
  }) {

    double proteinPercent;
    double fatPercent;
    double carbsPercent;

    switch (goal) {
      case 'Penurunan Berat Badan':
        proteinPercent = 0.30; // 30% of calories from protein
        fatPercent = 0.25; // 25% of calories from fat
        carbsPercent = 0.45; // 45% of calories from carbs
        break;
      case 'Penguatan Otot':
        proteinPercent = 0.25; // 25% of calories from protein
        fatPercent = 0.25; // 25% of calories from fat
        carbsPercent = 0.50; // 50% of calories from carbs
        break;
      default:
        proteinPercent = 0.25; // 25% of calories from protein
        fatPercent = 0.25; // 25% of calories from fat
        carbsPercent = 0.50; // 50% of calories from carbs
    }

    // Calculate grams of each macronutrient
    // Protein & Carbs = 4 calories per gram
    // Fat = 9 calories per gram
    return {
      'proteinGoal': (calories * proteinPercent / 4).round(),
      'fatGoal': (calories * fatPercent / 9).round(),
      'carbsGoal': (calories * carbsPercent / 4).round(),
    };
  }

  static int calculateWaterIntake({
    required double weight, // in kg
    required String activityLevel,
  }) {
    double baseWater = weight * 33; // Using 33ml as a middle ground

    double activityMultiplier = switch (activityLevel) {
      'Tidak Aktif' => 1.0,
      'Ringan' => 1.1,
      'Sedang' => 1.2,
      'Aktif' => 1.3,
      'Sangat Aktif' => 1.4,
      _ => 1.0,
    };

    return (baseWater * activityMultiplier).round();
  }

  static int calculateProteinNeeds({
    required double weight, // in kg
    required String activityLevel,
    required String goal,
  }) {
    double proteinMultiplier = switch (goal) {
      'Penurunan Berat Badan' => 2.0, // Higher protein for muscle preservation
      'Penguatan Otot' => 2.2, // Higher protein for muscle growth
      _ => 1.8, // Maintenance
    };

    if (activityLevel == 'Aktif' || activityLevel == 'Sangat Aktif') {
      proteinMultiplier += 0.2;
    }

    return (weight * proteinMultiplier).round();
  }
}
