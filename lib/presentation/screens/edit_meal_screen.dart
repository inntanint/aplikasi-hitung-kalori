import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/model_food.dart';
import '../cubit/food_log_cubit.dart';

class EditMealScreen extends StatefulWidget {
  final FoodItem meal;

  const EditMealScreen({super.key, required this.meal});

  @override
  State<EditMealScreen> createState() => _EditMealScreenState();
}

class _EditMealScreenState extends State<EditMealScreen> {
  late FoodItem editableMeal;

  @override
  void initState() {
    super.initState();
    editableMeal = widget.meal;
  }

  Future<void> _saveMeal(BuildContext context) async {
    context.read<FoodLogCubit>().updateMeal(editableMeal);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ubah Detail Makanan'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            TextField(
              decoration: InputDecoration(labelText: 'Nama Makanan'),
              controller: TextEditingController(text: editableMeal.name),
              onChanged: (value) => editableMeal = editableMeal.copyWith(name: value),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Kalori (kcal)'),
              keyboardType: TextInputType.number,
              controller: TextEditingController(
                text: editableMeal.calories.toStringAsFixed(1),
              ),
              onChanged: (value) => editableMeal = editableMeal.copyWith(
                calories: double.tryParse(value) ?? 0.0,
              ),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Protein (g)'),
              keyboardType: TextInputType.number,
              controller: TextEditingController(
                text: editableMeal.protein.toStringAsFixed(1),
              ),
              onChanged: (value) => editableMeal = editableMeal.copyWith(
                protein: double.tryParse(value) ?? 0.0,
              ),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Karbohidrat (g)'),
              keyboardType: TextInputType.number,
              controller: TextEditingController(
                text: editableMeal.carbs.toStringAsFixed(1),
              ),
              onChanged: (value) => editableMeal = editableMeal.copyWith(
                carbs: double.tryParse(value) ?? 0.0,
              ),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Lemak (g)'),
              keyboardType: TextInputType.number,
              controller: TextEditingController(
                text: editableMeal.fat.toStringAsFixed(1),
              ),
              onChanged: (value) => editableMeal = editableMeal.copyWith(
                fat: double.tryParse(value) ?? 0.0,
              ),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Kuantitas (g)'),
              keyboardType: TextInputType.number,
              controller: TextEditingController(
                text: editableMeal.quantity.toStringAsFixed(1),
              ),
              onChanged: (value) => editableMeal = editableMeal.copyWith(
                quantity: double.tryParse(value) ?? 0.0,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 40, 20, 20),
              child: ElevatedButton(
                onPressed: () {
                  _saveMeal(context);
                },
                child: Text(
                  'Simpan',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
