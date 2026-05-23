import 'package:hive_flutter/hive_flutter.dart';
import '../models/transaction.dart';

class DBService {
  static const String _txBoxName = 'transactions';
  static const String _settingsBoxName = 'settings';

  Future<void> init() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(TransactionAdapter());
    }
    await Hive.openBox<Transaction>(_txBoxName);
    await Hive.openBox(_settingsBoxName);
  }

  Box<Transaction> get _txBox => Hive.box<Transaction>(_txBoxName);
  Box get _settingsBox => Hive.box(_settingsBoxName);

  List<Transaction> getTransactions() {
    return _txBox.values.toList()..sort((a, b) => b.date.compareTo(a.date));
  }

  Future<void> addTransaction(Transaction transaction) async {
    await _txBox.put(transaction.id, transaction);
  }

  Future<void> deleteTransaction(String id) async {
    await _txBox.delete(id);
  }

  Future<void> clearTransactions() async {
    await _txBox.clear();
  }

  // --- Settings ---
  bool get hasSeenOnboarding => _settingsBox.get('hasSeenOnboarding', defaultValue: false);
  Future<void> setHasSeenOnboarding(bool value) async => await _settingsBox.put('hasSeenOnboarding', value);

  String get userName => _settingsBox.get('userName', defaultValue: 'Friend');
  Future<void> setUserName(String name) async => await _settingsBox.put('userName', name);

  double get monthlyBudget => _settingsBox.get('monthlyBudget', defaultValue: 1000.0);
  Future<void> setMonthlyBudget(double budget) async => await _settingsBox.put('monthlyBudget', budget);
}
