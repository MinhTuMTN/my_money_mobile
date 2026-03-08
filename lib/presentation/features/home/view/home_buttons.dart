import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_money/core/routing/route_name.dart';

class HomeButtons extends StatelessWidget {
  const HomeButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          ButtonItem(
            isPrimary: true,
            title: "Add",
            icon: Icons.add,
            onTap: () {
              context.push(RouteName.ADD_EXPENSE_SCREEN);
            },
          ),
          ButtonItem(
            isPrimary: false,
            title: "Budgets",
            icon: Icons.savings,
            onTap: () {},
          ),
          ButtonItem(
            isPrimary: false,
            title: "Bills",
            icon: Icons.receipt_long,
            onTap: () {},
          ),
          ButtonItem(
            isPrimary: false,
            title: "Statistics",
            icon: Icons.bar_chart,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class ButtonItem extends StatelessWidget {
  const ButtonItem({
    super.key,
    required this.isPrimary,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  final bool isPrimary;
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;
    var textTheme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        spacing: 8,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: isPrimary ? colorScheme.secondary : Colors.white,
              // border: Border.all(
              //   color: isPrimary ? AppColors.primaryGreen : Colors.grey,
              //   width: 1,
              // ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: const Color.fromARGB(24, 0, 0, 0),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
                BoxShadow(
                  color: const Color.fromARGB(24, 0, 0, 0),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),

            child: Icon(
              icon,
              color: isPrimary ? Colors.white : colorScheme.onSecondary,
            ),
          ),
          Text(
            title,
            style: textTheme.bodySmall!.copyWith(
              color: colorScheme.onSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
