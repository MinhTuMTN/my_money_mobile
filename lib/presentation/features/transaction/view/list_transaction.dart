import 'package:flutter/material.dart';
import 'package:my_money/core/dto/transaction.dart';
import 'package:my_money/presentation/features/transaction/view/list_transaction_by_month.dart';

class ListTransaction extends StatefulWidget {
  const ListTransaction({super.key});

  @override
  State<ListTransaction> createState() => _ListTransactionState();
}

class _ListTransactionState extends State<ListTransaction> {
  final Map<String, List<Transaction>> fakeData = {
    "09/2025": [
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
        id: "t4",
        title: "Shopping at mall",
        amount: -210990, // expense
        date: DateTime(2025, 9, 15),
        category: "Shopping",
        categoryIcon: "https://img.icons8.com/ios-filled/50/shopping-cart.png",
        note: "New shoes",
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
      Transaction(
        id: "t6",
        title: "Uber ride",
        amount: -12300, // expense
        date: DateTime(2025, 9, 22),
        category: "Transport",
        categoryIcon: "https://img.icons8.com/ios-filled/50/car.png",
      ),
      Transaction(
        id: "t7",
        title: "Salary received",
        amount: 25000000, // income: +25 triệu
        date: DateTime(2025, 9, 25),
        category: "Income",
        categoryIcon: "https://img.icons8.com/ios-filled/50/money-bag.png",
        note: "Monthly salary",
      ),
    ],

    "08/2025": [
      Transaction(
        id: "t8",
        title: "Weekend trip",
        amount: -180000,
        date: DateTime(2025, 8, 2),
        category: "Travel",
        categoryIcon:
            "https://img.icons8.com/ios-filled/50/airplane-take-off.png",
        note: "Da Nang beach",
      ),
      Transaction(
        id: "t9",
        title: "Dinner date",
        amount: -45500,
        date: DateTime(2025, 8, 4),
        category: "Food & Drink",
        categoryIcon: "https://img.icons8.com/ios-filled/50/restaurant.png",
      ),
      Transaction(
        id: "t10",
        title: "Bus ticket",
        amount: -8000,
        date: DateTime(2025, 8, 6),
        category: "Transport",
        categoryIcon: "https://img.icons8.com/ios-filled/50/bus.png",
      ),
      Transaction(
        id: "t11",
        title: "New clothes",
        amount: -130750,
        date: DateTime(2025, 8, 10),
        category: "Shopping",
        categoryIcon: "https://img.icons8.com/ios-filled/50/shopping-cart.png",
      ),
      Transaction(
        id: "t12",
        title: "Groceries",
        amount: -68900,
        date: DateTime(2025, 8, 15),
        category: "Food & Drink",
        categoryIcon: "https://img.icons8.com/ios-filled/50/ingredients.png",
      ),
      Transaction(
        id: "t13",
        title: "Grab ride",
        amount: -10500,
        date: DateTime(2025, 8, 20),
        category: "Transport",
        categoryIcon: "https://img.icons8.com/ios-filled/50/car.png",
      ),
      Transaction(
        id: "t14",
        title: "Freelance payment",
        amount: 5000000, // income
        date: DateTime(2025, 8, 29),
        category: "Income",
        categoryIcon: "https://img.icons8.com/ios-filled/50/money-bag.png",
      ),
    ],

    "07/2025": [
      Transaction(
        id: "t15",
        title: "Flight to HCMC",
        amount: -95000,
        date: DateTime(2025, 7, 3),
        category: "Travel",
        categoryIcon:
            "https://img.icons8.com/ios-filled/50/airplane-take-off.png",
      ),
      Transaction(
        id: "t16",
        title: "Lunch buffet",
        amount: -25300,
        date: DateTime(2025, 7, 6),
        category: "Food & Drink",
        categoryIcon: "https://img.icons8.com/ios-filled/50/restaurant.png",
      ),
      Transaction(
        id: "t17",
        title: "Taxi ride",
        amount: -13200,
        date: DateTime(2025, 7, 8),
        category: "Transport",
        categoryIcon: "https://img.icons8.com/ios-filled/50/car.png",
      ),
      Transaction(
        id: "t18",
        title: "Online shopping",
        amount: -99900,
        date: DateTime(2025, 7, 12),
        category: "Shopping",
        categoryIcon: "https://img.icons8.com/ios-filled/50/shopping-cart.png",
      ),
      Transaction(
        id: "t19",
        title: "Supermarket",
        amount: -54600,
        date: DateTime(2025, 7, 17),
        category: "Food & Drink",
        categoryIcon: "https://img.icons8.com/ios-filled/50/ingredients.png",
      ),
      Transaction(
        id: "t20",
        title: "Gas refill",
        amount: -36400,
        date: DateTime(2025, 7, 22),
        category: "Transport",
        categoryIcon: "https://img.icons8.com/ios-filled/50/gas-station.png",
      ),
      Transaction(
        id: "t21",
        title: "Bonus received",
        amount: 3000000, // income
        date: DateTime(2025, 7, 28),
        category: "Income",
        categoryIcon: "https://img.icons8.com/ios-filled/50/money-bag.png",
      ),
    ],
  };

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: fakeData.length,
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) {
        final month = fakeData.keys.elementAt(index);
        final transactions = fakeData[month]!;
        return ListTransactionByMonth(month: month, transactions: transactions);
      },
    );
  }
}
