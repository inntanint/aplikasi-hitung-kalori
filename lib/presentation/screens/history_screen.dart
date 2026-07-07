import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/food_log_cubit.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Progress Mingguan'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: BlocBuilder<FoodLogCubit, FoodLogState>(
          builder: (context, state) {
            if (state.isLoading) {
              return Center(child: CircularProgressIndicator());
            }

            return Column(
              children: [
                SizedBox(
                  height: 300,
                  child: BarChart(
                    BarChartData(
                      alignment: BarChartAlignment.spaceAround,
                      maxY: 2500,
                      barGroups: state.weeklyData.asMap().entries.map((entry) {
                        return BarChartGroupData(
                          x: entry.key,
                          barRods: [
                            BarChartRodData(
                              toY: entry.value,
                              color: Colors.orange,
                              width: 20,
                              fromY: 0,
                            ),
                          ],
                        );
                      }).toList(),
                      titlesData: FlTitlesData(
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) => Text('${value.toInt()}'),
                            interval: 500,
                          ),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              switch (value.toInt()) {
                                case 0:
                                  return Text('Sen');
                                case 1:
                                  return Text('Sel');
                                case 2:
                                  return Text('Rab');
                                case 3:
                                  return Text('Kam');
                                case 4:
                                  return Text('Jum');
                                case 5:
                                  return Text('Sab');
                                case 6:
                                  return Text('Min');
                                default:
                                  return Text('');
                              }
                            },
                          ),
                        ),
                        topTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        rightTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                      ),
                      gridData: FlGridData(show: true, horizontalInterval: 500),
                      borderData: FlBorderData(
                        show: true,
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24),
                _buildWeeklyStats(state),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildWeeklyStats(FoodLogState state) {
    final avgCalories = state.weeklyData.isEmpty
        ? 0.0
        : state.weeklyData.reduce((a, b) => a + b) / state.weeklyData.length;

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 5,
      color: Colors.white,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Rangkuman Mingguan',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatItem(
                  'Rata-rata',
                  '${avgCalories.toInt()} kcal',
                  Icons.analytics,
                ),
                _buildStatItem(
                  'Paling tinggi',
                  '${state.weeklyData.isEmpty ? 0 : state.weeklyData.reduce((a, b) => a > b ? a : b).toInt()} kcal',
                  Icons.arrow_upward,
                ),
                _buildStatItem(
                  'Terendah',
                  '${state.weeklyData.isEmpty ? 0 : state.weeklyData.reduce((a, b) => a < b ? a : b).toInt()} kcal',
                  Icons.arrow_downward,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.orange),
        SizedBox(height: 4),
        Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
        Text(
          value,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
      ],
    );
  }
}
