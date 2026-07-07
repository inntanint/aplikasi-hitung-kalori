import 'dart:math';

import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/local/preference_manager.dart';
import '../../data/models/model_data.dart';
import 'macro_indicator.dart';

class DailyTracker extends StatefulWidget {
  final double calories;
  final double protein;
  final double carbs;
  final double fat;

  const DailyTracker({
    super.key,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
  });

  @override
  State<DailyTracker> createState() => _DailyTrackerState();
}

class _DailyTrackerState extends State<DailyTracker> {
  UserData? userData;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final prefManager = PreferenceManager(prefs);
    userData = prefManager.getUserData();
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final targetCalories = userData?.estimatedCalories.toDouble() ?? 2000.0;
    double progress = widget.calories / targetCalories;
    progress = min(progress, 1.0);

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
            ),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              'Target Kalori Harian: ${userData?.estimatedCalories ?? 2000} kcal',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 16),
          CircularPercentIndicator(
            radius: 80.0,
            lineWidth: 8.0,
            percent: progress,
            center: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                    Icons.local_fire_department,
                    color: Colors.orangeAccent,
                ),
                Text(
                  '${widget.calories.toInt()} kcal',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            progressColor: Colors.orangeAccent,
          ),
          SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              MacroIndicator(
                label: 'Protein',
                value: widget.protein,
                goal: (userData?.proteinGoal ?? 0).toDouble(),
                color: Colors.green,
              ),
              MacroIndicator(
                label: 'Lemak',
                value: widget.fat,
                goal: (userData?.fatGoal ?? 0).toDouble(),
                color: Colors.redAccent,
              ),
              MacroIndicator(
                label: 'Karbohidrat',
                value: widget.carbs,
                goal: (userData?.carbsGoal ?? 0).toDouble(),
                color: Colors.purpleAccent,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
