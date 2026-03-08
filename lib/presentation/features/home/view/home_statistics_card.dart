import 'package:flutter/material.dart';
import 'dart:math' as math;

class HomeStatisticsCard extends StatelessWidget {
  const HomeStatisticsCard({super.key});

  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;
    var textTheme = Theme.of(context).textTheme;
    return Container(
      color: colorScheme.surface,
      padding: const EdgeInsets.all(16),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF16a34a), Color(0xFF14532d)],
          ),
          borderRadius: BorderRadius.all(Radius.circular(16)),
          boxShadow: [
            BoxShadow(
              color: Color.fromARGB(82, 34, 197, 51),
              offset: Offset(0, 20),
              blurRadius: 25,
              spreadRadius: -5,
            ),
            BoxShadow(
              color: Color.fromARGB(62, 34, 197, 51),
              offset: Offset(0, 8),
              blurRadius: 10,
              spreadRadius: -6,
            ),
          ],
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Total balance",
                  style: textTheme.bodyMedium!.copyWith(
                    color: colorScheme.onInverseSurface,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  "150,000,000 ₫",
                  style: textTheme.titleMedium!.copyWith(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onInverseSurface,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              spacing: 16,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CardItem(
                  title: "Income",
                  value: "+ 10,000,000 ₫",
                  icon: Icons.arrow_downward_outlined,
                ),
                CardItem(
                  title: "Expense",
                  value: "- 10,000,000 ₫",
                  icon: Icons.arrow_upward_outlined,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CardItem extends StatelessWidget {
  const CardItem({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    var textTheme = Theme.of(context).textTheme;
    var colorScheme = Theme.of(context).colorScheme;
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(25, 255, 255, 255),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              spacing: 4,
              children: [
                Transform.rotate(
                  angle: math.pi / 4,
                  child: Icon(
                    icon,
                    color: colorScheme.onInverseSurface,
                    size: textTheme.bodySmall!.fontSize,
                  ),
                ),
                Text(
                  title,
                  style: textTheme.bodySmall!.copyWith(
                    color: colorScheme.onInverseSurface,
                  ),
                ),
              ],
            ),
            Text(
              value,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.start,
            ),
          ],
        ),
      ),
    );
  }
}
