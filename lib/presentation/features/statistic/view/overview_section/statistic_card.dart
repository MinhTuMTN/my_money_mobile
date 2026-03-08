import 'package:flutter/material.dart';
import 'package:my_money/presentation/features/statistic/view/overview_section/statistic_card_item.dart';
import 'package:my_money/presentation/features/statistic/viewmodel/statistic_view_model.dart';
import 'package:provider/provider.dart';

class StatisticCard extends StatelessWidget {
  const StatisticCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final viewModel = context.watch<StatisticViewModel>();
    final int selectedIndex = viewModel.selectedCardItemIndex;

    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFf2f8ff),
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        spacing: 12,
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Color(0xFFEAEAEA), width: 1.0),
              borderRadius: BorderRadius.circular(10.0),
              color: Colors.white,
            ),
            child: Row(
              children: [
                Expanded(
                  child: StatisticCardItem(
                    isIncome: false,
                    isIncrese: true,
                    value: "1.156.789",
                    isSelected: selectedIndex == 0,
                    onTap: () {
                      viewModel.selectedCardItemIndex = 0;
                    },
                  ),
                ),
                Expanded(
                  child: StatisticCardItem(
                    isIncome: true,
                    isIncrese: true,
                    value: "10.156.789",
                    isSelected: selectedIndex == 1,
                    onTap: () {
                      viewModel.selectedCardItemIndex = 1;
                    },
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Icon(Icons.bar_chart, color: colorScheme.primary),
                const SizedBox(width: 10),

                Expanded(
                  child: RichText(
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      children: <TextSpan>[
                        TextSpan(
                          text: "Increase 123.456VND ",
                          style: TextStyle(color: Colors.green.shade700),
                        ),
                        const TextSpan(
                          text: "compared to this time last month",
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
