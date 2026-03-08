import 'package:flutter/material.dart';
import 'package:my_money/presentation/features/transaction/view/add_expensive_input.dart';
import 'package:my_money/presentation/features/transaction/view/add_expensive_header.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [AddExpensiveHeader(), AddExpensiveInput()],
          ),
        ),
      ),
    );
  }
}
