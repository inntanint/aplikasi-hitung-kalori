import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/model_food.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../cubit/food_log_cubit.dart';
import 'edit_meal_screen.dart';

class MealDetailScreen extends StatelessWidget {
  final FoodItem meal;

  const MealDetailScreen({super.key, required this.meal});

  void _deleteMeal(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Hapus Makanan'),
        content: Text('Apakah Kamu yakin ingin menghapus makanan ini??'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              context.read<FoodLogCubit>().deleteMeal(meal);
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: Text('Ya', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _editMeal(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => EditMealScreen(meal: meal)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(meal.name,),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (meal.imageUrl != null)
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    meal.imageUrl!,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            SizedBox(height: 16),
            Text(
              'Detail',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            DetailListItem(
              icon: Icons.local_fire_department,
              label: 'Kalori',
              value: '${meal.calories.toStringAsFixed(1)} kcal',
            ),
            DetailListItem(
              icon: Icons.fitness_center,
              label: 'Protein',
              value: '${meal.protein.toStringAsFixed(1)} g',
            ),
            DetailListItem(
              icon: Icons.grain,
              label: 'Karbohidrat',
              value: '${meal.carbs.toStringAsFixed(1)} g',
            ),
            DetailListItem(
              icon: Icons.oil_barrel,
              label: 'Lemak',
              value: '${meal.fat.toStringAsFixed(1)} g',
            ),
            DetailListItem(
              icon: Icons.scale,
              label: 'Kuantitas',
              value: '${meal.quantity.toStringAsFixed(1)} g',
            ),
            DetailListItem(
              icon: Icons.access_time,
              label: 'Tanggal',
              value: timeago.format(meal.timestamp),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 40, 20, 20),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        fixedSize: Size(120, 34),
                    ),
                    onPressed: () {
                      _editMeal(context);
                    },
                    child: Text(
                      'Edit',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 40, 20, 20),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      fixedSize: Size(120, 34),
                      backgroundColor: Colors.redAccent
                    ),
                    onPressed: () {
                      _deleteMeal(context);
                    },
                    child: Text(
                      'Hapus',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class DetailListItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const DetailListItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(
              icon,
              size: 28,
              color: Colors.green,
          ),
          SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }
}
