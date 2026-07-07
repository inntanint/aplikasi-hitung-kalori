import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hitung_kalori/presentation/cubit/food_log_cubit.dart';
import 'package:hitung_kalori/presentation/screens/home_screen.dart';
import 'package:hitung_kalori/presentation/screens/main_screen.dart';
import 'package:hitung_kalori/presentation/screens/onboarding_screen.dart';
import 'package:hitung_kalori/presentation/screens/settings_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/repositories/food_repository.dart';
import 'data/services/food_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final showOnboarding = !(prefs.getBool('onboarding_complete') ?? false);

  final foodService = FoodService();
  final foodRepository = FoodRepository(foodService, prefs);

  runApp(
      MyApp(
          showOnboarding: showOnboarding,
          foodRepository: foodRepository
      ),
  );
}

class MyApp extends StatelessWidget {
  final bool showOnboarding;
  final FoodRepository foodRepository;

  const MyApp({
    super.key,
    required this.showOnboarding,
    required this.foodRepository,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FoodLogCubit(foodRepository)..loadDailyLog(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.green,
          visualDensity: VisualDensity.adaptivePlatformDensity,
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: AppBarTheme(
            centerTitle: true,
            elevation: 0,
            iconTheme: IconThemeData(color: Colors.black),
            backgroundColor: Colors.white,
            titleTextStyle: TextStyle(
              color: Colors.black,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ButtonStyle(
              shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                ),
              ),
            ),
          ),
          useMaterial3: false,
        ),
        home: showOnboarding ? OnboardingScreen() : MainScreen(),
        routes: {
          '/main': (context) => MainScreen(),
          '/home': (context) => HomeScreen(),
          '/onboarding': (context) => OnboardingScreen(),
          '/settings': (context) => SettingsScreen(),
        },
      ),
    );
  }
}
