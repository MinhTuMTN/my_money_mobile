import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:my_money/core/theme/app_colors.dart';

class HomeSpendingTrend extends StatelessWidget {
  const HomeSpendingTrend({super.key});

  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;
    var textTheme = Theme.of(context).textTheme;
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                "Spending Trend",
                style: textTheme.titleMedium!.copyWith(fontSize: 18),
              ),
            ],
          ),
          SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: colorScheme.surfaceBright,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color.fromARGB(255, 226, 226, 226),
              ),
            ),
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "This week",
                      style: textTheme.titleMedium!.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text("200,000 đ", style: textTheme.titleMedium),
                  ],
                ),
                SpendingLineChart(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SpendingLineChart extends StatelessWidget {
  const SpendingLineChart({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: LineChart(
        LineChartData(
          minX: 0,
          maxX: 6,
          minY: 0,
          maxY: 6,

          clipData: FlClipData.none(),
          gridData: const FlGridData(show: false),
          titlesData: const FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: const [
                FlSpot(0, 2),
                FlSpot(1, 1.5),
                FlSpot(2, 4.2),
                FlSpot(3, 3.8),
                FlSpot(4, 3.2),
                FlSpot(5, 4.8),
                FlSpot(6, 3.8),
              ],
              isCurved: true,
              curveSmoothness: 0.4,
              barWidth: 7,
              color: const Color(0xFF22C55E),

              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, bar, index) {
                  return FlDotCirclePainter(
                    radius: 6,
                    color: Colors.white,
                    strokeWidth: 4,
                    strokeColor: const Color(0xFF22C55E),
                  );
                },
              ),

              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color.fromARGB(255, 176, 245, 200),
                    const Color.fromARGB(255, 221, 248, 235),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
