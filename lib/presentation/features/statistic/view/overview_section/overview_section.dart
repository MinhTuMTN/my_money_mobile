import 'package:flutter/material.dart';
import 'package:my_money/presentation/features/statistic/view/overview_section/month_navigator.dart';
import 'package:my_money/presentation/features/statistic/view/overview_section/overview_chart.dart';
import 'package:my_money/presentation/features/statistic/view/overview_section/statistic_card.dart';

class OverviewSection extends StatelessWidget {
  const OverviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text("Overview", style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        )),
        SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: Card(
            elevation: 2.0,
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  MonthNavigator(),
                  SizedBox(height: 10),
                  StatisticCard(),
                  DonutChartExample()
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
}