import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/transaction.dart';
import '../services/db_service.dart';
import '../services/ai_service.dart';
import 'expense_event.dart';
import 'expense_state.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  final DBService dbService;
  final AIService aiService;

  ExpenseBloc({required this.dbService, required this.aiService})
      : super(ExpenseInitial()) {
    on<LoadExpenses>(_onLoadExpenses);
    on<AddExpense>(_onAddExpense);
    on<AddExpenseFromAI>(_onAddExpenseFromAI);
    on<AddExpenseFromImage>(_onAddExpenseFromImage);
    on<DeleteExpense>(_onDeleteExpense);
  }

  double _calculateTotal(List<Transaction> transactions) {
    return transactions.fold(0.0, (sum, item) => sum + item.amount);
  }

  void _onLoadExpenses(LoadExpenses event, Emitter<ExpenseState> emit) {
    emit(ExpenseLoading());
    try {
      final transactions = dbService.getTransactions();
      emit(ExpenseLoaded(
        transactions: transactions,
        totalExpenses: _calculateTotal(transactions),
      ));
    } catch (e) {
      emit(ExpenseError(e.toString()));
    }
  }

  Future<void> _onAddExpense(
      AddExpense event, Emitter<ExpenseState> emit) async {
    try {
      await dbService.addTransaction(event.transaction);
      if (state is ExpenseLoaded) {
        final currentState = state as ExpenseLoaded;
        final updatedTransactions = [
          event.transaction,
          ...currentState.transactions
        ];
        updatedTransactions.sort((a, b) => b.date.compareTo(a.date));
        
        emit(currentState.copyWith(
          transactions: updatedTransactions,
          totalExpenses: _calculateTotal(updatedTransactions),
          aiMessage: null,
        ));
      } else {
        add(LoadExpenses());
      }
    } catch (e) {
      emit(ExpenseError(e.toString()));
    }
  }

  Future<void> _onAddExpenseFromAI(
      AddExpenseFromAI event, Emitter<ExpenseState> emit) async {
    final currentState = state;
    if (currentState is ExpenseLoaded) {
      // Keep showing current state but maybe we can add a loading indicator for AI later
      // For now, let's just proceed.
      final parsedData = await aiService.parseExpense(event.textInput);
      
      if (parsedData != null && parsedData.containsKey('amount')) {
        try {
          final amount = double.parse(parsedData['amount'].toString());
          final description = parsedData['description'] ?? 'AI Added';
          final category = parsedData['category'] ?? 'Other';
          
          final transaction = Transaction.create(
            amount: amount,
            description: description,
            category: category,
            date: DateTime.now(),
          );
          
          await dbService.addTransaction(transaction);
          
          final updatedTransactions = [
            transaction,
            ...currentState.transactions
          ];
          updatedTransactions.sort((a, b) => b.date.compareTo(a.date));
          
          emit(currentState.copyWith(
            transactions: updatedTransactions,
            totalExpenses: _calculateTotal(updatedTransactions),
            aiMessage: 'Successfully added: \$description (\$\$amount)',
          ));
        } catch (e) {
          emit(currentState.copyWith(aiMessage: 'Failed to parse AI response.'));
        }
      } else {
        emit(currentState.copyWith(aiMessage: 'AI could not understand the expense.'));
      }
    }
  }

  Future<void> _onAddExpenseFromImage(
      AddExpenseFromImage event, Emitter<ExpenseState> emit) async {
    final currentState = state;
    if (currentState is ExpenseLoaded) {
      final parsedData = await aiService.parseExpenseFromImage(event.imageBytes);
      
      if (parsedData != null && parsedData.containsKey('amount')) {
        try {
          final amount = double.parse(parsedData['amount'].toString());
          final description = parsedData['description'] ?? 'Scanned Bill';
          final category = parsedData['category'] ?? 'Other';
          
          final transaction = Transaction.create(
            amount: amount,
            description: description,
            category: category,
            date: DateTime.now(),
          );
          
          await dbService.addTransaction(transaction);
          
          final updatedTransactions = [
            transaction,
            ...currentState.transactions
          ];
          updatedTransactions.sort((a, b) => b.date.compareTo(a.date));
          
          emit(currentState.copyWith(
            transactions: updatedTransactions,
            totalExpenses: _calculateTotal(updatedTransactions),
            aiMessage: 'Scanned & added: \$description (\$\$amount)',
          ));
        } catch (e) {
          emit(currentState.copyWith(aiMessage: 'Failed to parse scanned bill.'));
        }
      } else {
        emit(currentState.copyWith(aiMessage: 'AI could not read the bill.'));
      }
    }
  }

  Future<void> _onDeleteExpense(
      DeleteExpense event, Emitter<ExpenseState> emit) async {
    try {
      await dbService.deleteTransaction(event.id);
      if (state is ExpenseLoaded) {
        final currentState = state as ExpenseLoaded;
        final updatedTransactions = currentState.transactions
            .where((t) => t.id != event.id)
            .toList();
        
        emit(currentState.copyWith(
          transactions: updatedTransactions,
          totalExpenses: _calculateTotal(updatedTransactions),
        ));
      }
    } catch (e) {
      emit(ExpenseError(e.toString()));
    }
  }
}
