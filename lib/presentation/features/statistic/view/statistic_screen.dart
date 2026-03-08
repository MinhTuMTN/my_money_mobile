import 'package:flutter/material.dart';
import 'package:my_money/presentation/common/widget/header.dart';
import 'package:my_money/presentation/features/statistic/view/overview_section/overview_section.dart';
import 'package:my_money/presentation/features/statistic/viewmodel/statistic_view_model.dart';
import 'package:provider/provider.dart';

class StatisticScreen extends StatelessWidget {
  const StatisticScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => StatisticViewModel(),
      child: Builder(
        builder: (context) {
          final colorScheme = Theme.of(context).colorScheme;
          return Scaffold(
            body: Container(
              color: Color(0xFFF2F2F6),
              child: SafeArea(
                bottom: true,
                top: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Header(
                      title: Text(
                        "Expensive Management",
                        style: TextStyle(
                          color: colorScheme.onInverseSurface,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [OverviewSection()],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
