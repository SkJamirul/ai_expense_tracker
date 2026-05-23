import 'package:equatable/equatable.dart';
import '../models/transaction.dart';

abstract class ExpenseState extends Equatable {
  const ExpenseState();

  @override
  List<Object?> get props => [];
}

class ExpenseInitial extends ExpenseState {}

class ExpenseLoading extends ExpenseState {}

class ExpenseLoaded extends ExpenseState {
  final List<Transaction> transactions;
  final double totalExpenses;
  final String? aiMessage;

  const ExpenseLoaded({
    required this.transactions,
    required this.totalExpenses,
    this.aiMessage,
  });

  @override
  List<Object?> get props => [transactions, totalExpenses, aiMessage];

  ExpenseLoaded copyWith({
    List<Transaction>? transactions,
    double? totalExpenses,
    String? aiMessage,
  }) {
    return ExpenseLoaded(
      transactions: transactions ?? this.transactions,
      totalExpenses: totalExpenses ?? this.totalExpenses,
      aiMessage: aiMessage, // allow null to clear message
    );
  }
}

class ExpenseError extends ExpenseState {
  final String message;

  const ExpenseError(this.message);

  @override
  List<Object?> get props => [message];
}
