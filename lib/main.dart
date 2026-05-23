import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'services/db_service.dart';
import 'services/ai_service.dart';
import 'blocs/expense_bloc.dart';
import 'blocs/expense_event.dart';
import 'screens/dashboard_screen.dart';
import 'screens/onboarding_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final dbService = DBService();
  await dbService.init();

  final aiService = AIService();

  runApp(MyApp(dbService: dbService, aiService: aiService));
}

class MyApp extends StatelessWidget {
  final DBService dbService;
  final AIService aiService;

  const MyApp({Key? key, required this.dbService, required this.aiService})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ExpenseBloc(
        dbService: dbService,
        aiService: aiService,
      )..add(LoadExpenses()),
      child: MaterialApp(
        title: 'AI Expense Tracker',
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          primaryColor: Colors.deepPurpleAccent,
          colorScheme: const ColorScheme.dark(
            primary: Colors.deepPurpleAccent,
            secondary: Colors.tealAccent,
            surface: Color(0xFF1E1E2C),
            background: Color(0xFF12121D),
          ),
          scaffoldBackgroundColor: const Color(0xFF12121D),
          cardTheme: CardTheme(
            color: const Color(0xFF1E1E2C),
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
          ),
          useMaterial3: true,
        ),
        home: dbService.hasSeenOnboarding ? const DashboardScreen() : OnboardingScreen(dbService: dbService),
      ),
    );
  }
}
