import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/utils/kalkulator_kalori.dart';
import '../../data/local/preference_manager.dart';
import '../../data/models/model_data.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  double? weight;
  double? height;
  int? age;
  String? activityLevel;
  String? gender;
  int estimatedCalories = 0;
  String? userGoal;

  final Map<String, String> activityLevelDescriptions = {
    'Tidak Aktif': 'Sedikit atau tidak olahraga',
    'Ringan': '1-3 hari/minggu olahraga',
    'Sedang': '3-5 hari/minggu olahraga',
    'Aktif': '6-7 hari/minggu olahraga',
    'Sangat Aktif': 'Latihan/olahraga yang sangat intens',
  };

  Future<void> _savePreferences() async {
    final maintenanceCalories = CalorieCalculator.fallbackEstimateCalories(
      weight: weight!,
      height: height!,
      age: age!,
      activityLevel: activityLevel!,
      gender: gender!,
    );

    final adjustedCalories = CalorieCalculator.calculateCaloriesBasedOnGoal(
      maintenanceCalories: maintenanceCalories,
      goal: userGoal!,
    );

    final macroGoals = CalorieCalculator.calculateMacroGoals(
      calories: adjustedCalories,
      goal: userGoal!,
    );

    setState(() {
      estimatedCalories = adjustedCalories;
    });

    final userData = UserData(
      weight: weight!,
      height: height!,
      age: age!,
      activityLevel: activityLevel!,
      gender: gender!,
      goal: userGoal!,
      estimatedCalories: adjustedCalories,
      proteinGoal: macroGoals['proteinGoal']!,
      fatGoal: macroGoals['fatGoal']!,
      carbsGoal: macroGoals['carbsGoal']!,
    );

    final prefManager = PreferenceManager(
      await SharedPreferences.getInstance(),
    );
    await prefManager.saveUserData(userData);
  }

  void _nextPage() {
    if (_currentPage < 6) {
      if (_currentPage == 5) {
        _savePreferences();
      }
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, '/main');
    }
  }

  void _skipToMain() {
    Navigator.pushReplacementNamed(context, '/main');
  }

  Widget _buildPage(String title, String assetPath, Widget inputField) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Image.asset(
                    assetPath,
                    fit: BoxFit.contain,
                    width: double.infinity,
                    height: 150, 
                ),
              ),
              Column(
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 24),
                  inputField,
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActivityLevelDropdown() {
    return Column(
      children: [
        DropdownButton<String>(
          value: activityLevel,
          isExpanded: true,
          items: activityLevelDescriptions.entries
              .map(
                (entry) => DropdownMenuItem(
                  value: entry.key,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.key,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        entry.value,
                        style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
          onChanged: (value) => setState(() => activityLevel = value),
          hint: Text('Pilih Tingkat Aktivitas'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: _currentPage == 0
          ? AppBar(
              automaticallyImplyLeading: false,
              actions: [
                TextButton(
                  onPressed: _skipToMain,
                  child: Text('Lewati',
                      style: TextStyle(
                          color: Colors.black,
                      ),
                  ),
                ),
              ],
            )
          : null,
      body: PageView(
        controller: _pageController,
        physics: NeverScrollableScrollPhysics(),
        onPageChanged: (index) => setState(() => _currentPage = index),
        children: [
          _buildPage(
            'Masukkan Berat Badan Anda',
            'assets/onboarding/onboarding_weight.png',
            TextField(
              keyboardType: TextInputType.number,
              onChanged: (value) => weight = double.tryParse(value),
              decoration: InputDecoration(labelText: 'Berat dalam kg'),
            ),
          ),
          _buildPage(
            'Masukkan Tinggi Badan Anda',
            'assets/onboarding/onboarding_height.png',
            TextField(
              keyboardType: TextInputType.number,
              onChanged: (value) => height = double.tryParse(value),
              decoration: InputDecoration(labelText: 'Tinggi dalam cm'),
            ),
          ),
          _buildPage(
            'Masukkan Usia Anda',
            'assets/onboarding/onboarding_age.png',
            TextField(
              keyboardType: TextInputType.number,
              onChanged: (value) => age = int.tryParse(value),
              decoration: InputDecoration(labelText: 'Umur dalam tahun'),
            ),
          ),
          _buildPage(
            'Pilih Tingkat Aktivitas Anda',
            'assets/onboarding/onboarding_activity_level.png',
            _buildActivityLevelDropdown(),
          ),
          _buildPage(
            'Pilih Jenis Kelamin Anda',
            'assets/onboarding/onboarding_gender.png',
            DropdownButton<String>(
              value: gender,
              isExpanded: true,
              items: [
                'Laki-Laki',
                'Perempuan',
              ].map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
              onChanged: (value) => setState(() => gender = value),
              hint: Text('Pilih Jenis Kelamin Anda'),
            ),
          ),
          _buildPage(
            'Apa tujuan Anda?',
            'assets/onboarding/onboarding_goal.png',
            DropdownButton<String>(
              value: userGoal,
              isExpanded: true,
              items: ['Penurunan Berat Badan', 'Pemeliharaan', 'Penguatan Otot']
                  .map(
                    (goal) => DropdownMenuItem(value: goal, child: Text(goal)),
                  )
                  .toList(),
              onChanged: (value) => setState(() => userGoal = value),
              hint: Text('Pilih Tujuan Anda'),
            ),
          ),
          _buildWelcomePage(),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            top: 20,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: 48,
                width: 120,
                child: TextButton(
                  onPressed: _currentPage > 0
                      ? () => _pageController.previousPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        )
                      : null,
                  child: Text(
                    _currentPage > 0 ? 'Kembali' : '',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
              SizedBox(
                height: 48,
                width: 120,
                child: ElevatedButton(
                  onPressed: _nextPage,
                  child: Text(
                    _currentPage == 6 ? 'Selesai' : 'Lanjut',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomePage() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            flex: 7,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Image.asset(
                'assets/onboarding/onboarding_welcome.png',
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),
          SizedBox(height: 16),
          Expanded(
            flex: 3,
            child: Column(
              children: [
                Text(
                  'Selamat datang di Hitung Kalori!',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16),
                Card(
                  margin: const EdgeInsets.all(14),
                  clipBehavior: Clip.antiAlias,
                  elevation: 5,
                  color: Colors.white,
                  shadowColor: Colors.black26,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Text(
                          'Target Kalori Harian Anda',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          '$estimatedCalories kcal',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
