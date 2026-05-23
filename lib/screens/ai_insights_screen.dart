import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/expense_bloc.dart';
import '../blocs/expense_state.dart';
import '../services/ai_service.dart';

class AIInsightsScreen extends StatefulWidget {
  const AIInsightsScreen({Key? key}) : super(key: key);

  @override
  State<AIInsightsScreen> createState() => _AIInsightsScreenState();
}

class _AIInsightsScreenState extends State<AIInsightsScreen> {
  String? _insights;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchInsights();
  }

  Future<void> _fetchInsights() async {
    final bloc = context.read<ExpenseBloc>();
    final state = bloc.state;
    if (state is ExpenseLoaded) {
      if (state.transactions.isEmpty) {
        setState(() {
          _insights =
              "You don't have any expenses yet. Add some to get AI insights!";
          _isLoading = false;
        });
        return;
      }

      final recentTx = state.transactions
          .take(20)
          .map((t) =>
              '\${t.date.toIso8601String()}: \${t.category} - \$\${t.amount} (\${t.description})')
          .join('\n');
      final aiService = AIService();
      final result = await aiService.getForecastAndInsights(recentTx);

      if (mounted) {
        setState(() {
          _insights = result;
          _isLoading = false;
        });
      }
    } else {
      setState(() {
        _insights = "Unable to load expenses for insights.";
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Forecast & Advisor')),
      body: _isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Analyzing trends and forecasting...'),
                ],
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Card(
                elevation: 12,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.auto_awesome,
                          size: 64, color: Colors.amber),
                      const SizedBox(height: 24),
                      const Text(
                        'Advisor Insight',
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _insights ?? 'No insights available.',
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 16, height: 1.5),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
