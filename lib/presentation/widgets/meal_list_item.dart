import 'package:flutter/material.dart';
import '../../data/models/model_food.dart';

class MealListItem extends StatelessWidget {
  final FoodItem meal;
  final String timeAgo;

  const MealListItem({super.key, required this.meal, required this.timeAgo});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 5,
      color: Colors.white,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        title: Text(meal.name),
        subtitle: Text('$timeAgo\n${meal.calories.toStringAsFixed(1)} kcal'),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
