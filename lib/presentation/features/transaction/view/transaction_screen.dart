import 'package:flutter/material.dart';
import 'package:my_money/presentation/common/widget/header.dart';
import 'package:my_money/presentation/features/transaction/view/category_tab_view.dart';
import 'package:my_money/presentation/features/transaction/view/list_transaction.dart';
import 'package:my_money/presentation/features/transaction/view/search_and_filter.dart';

class TransactionScreen extends StatefulWidget {
  const TransactionScreen({super.key});

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: SafeArea(
          bottom: true,
          top: false,
          child: Column(
            children: [
              Header(
                title: Text(
                  "Transaction History",
                  style: TextStyle(
                    color: colorScheme.onInverseSurface,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  child: Column(
                    children: [
                      SearchAndFilter(),
                      const SizedBox(height: 20),
                      CategoryTabView(),
                      const SizedBox(height: 20),
                      Expanded(child: ListTransaction())
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}