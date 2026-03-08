import 'package:flutter/material.dart';
import 'package:my_money/presentation/features/home/view/home_buttons.dart';
import 'package:my_money/presentation/features/home/view/home_header.dart';
import 'package:my_money/presentation/features/home/view/home_recent_transaction.dart';
import 'package:my_money/presentation/features/home/view/home_spending_trend.dart';
import 'package:my_money/presentation/features/home/view/home_statistics_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              HomeHeader(),
              HomeStatisticsCard(),
              HomeSpendingTrend(),
              HomeButtons(),
              HomeRecentTransaction(),
            ],
          ),
        ),
      ),
    );
  }
}
