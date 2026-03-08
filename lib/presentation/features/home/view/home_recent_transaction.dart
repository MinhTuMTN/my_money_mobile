import 'package:flutter/material.dart';
import 'package:my_money/core/dto/transaction.dart';
import 'package:my_money/presentation/features/transaction/view/transaction_item.dart';

class HomeRecentTransaction extends StatelessWidget {
  HomeRecentTransaction({super.key});

  final List<Transaction> _recentTransactions = [
    Transaction(
      id: "t1",
      title:
          "Flight to Hanoi with Minh Tu Nguyen and Vi Nguyen and Nguyen Van Thi A",
      amount: -12500000, // expense: -12.5 triệu
      date: DateTime(2025, 9, 5),
      category: "Travel",
      categoryIcon:
          "https://img.icons8.com/ios-filled/50/airplane-take-off.png",
      note: "Business trip",
    ),
    Transaction(
      id: "t2",
      title:
          "Lunch with friends (include Minh Tu Nguyen, Nguyen Ngoc Tuyet Vi)",
      amount: -155000, // expense
      date: DateTime(2025, 9, 7),
      category: "Food & Drink",
      categoryIcon: "https://img.icons8.com/ios-filled/50/restaurant.png",
      note: "Pho + coffee",
    ),
    Transaction(
      id: "t3",
      title: "Gas refill",
      amount: -40000, // expense
      date: DateTime(2025, 9, 10),
      category: "Transport",
      categoryIcon: "https://img.icons8.com/ios-filled/50/gas-station.png",
    ),
    Transaction(
      id: "t5",
      title: "Groceries",
      amount: -75200, // expense
      date: DateTime(2025, 9, 20),
      category: "Food & Drink",
      categoryIcon: "https://img.icons8.com/ios-filled/50/ingredients.png",
      note: "Weekly groceries",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;
    var textTheme = Theme.of(context).textTheme;
    return Container(
      margin: const EdgeInsets.only(top: 24),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Recent transactions",
                style: textTheme.titleMedium!.copyWith(fontSize: 18),
              ),
              Text(
                "See All",
                style: textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colorScheme.primary,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          ListView.builder(
            itemCount: _recentTransactions.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final transaction = _recentTransactions[index];
              return TransactionItem(transaction: transaction);
            },
          ),
        ],
      ),
    );
  }
}
