import 'dart:typed_data';
import 'package:equatable/equatable.dart';
import '../models/transaction.dart';

abstract class ExpenseEvent extends Equatable {
  const ExpenseEvent();

  @override
  List<Object?> get props => [];
}

class LoadExpenses extends ExpenseEvent {}

class AddExpense extends ExpenseEvent {
  final Transaction transaction;

  const AddExpense(this.transaction);

  @override
  List<Object?> get props => [transaction];
}

class AddExpenseFromAI extends ExpenseEvent {
  final String textInput;

  const AddExpenseFromAI(this.textInput);

  @override
  List<Object?> get props => [textInput];
}

class AddExpenseFromImage extends ExpenseEvent {
  final Uint8List imageBytes;

  const AddExpenseFromImage(this.imageBytes);

  @override
  List<Object?> get props => [imageBytes];
}

class DeleteExpense extends ExpenseEvent {
  final String id;

  const DeleteExpense(this.id);

  @override
  List<Object?> get props => [id];
}
