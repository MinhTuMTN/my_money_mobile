import 'package:flutter/material.dart';

class AddExpensiveHeader extends StatelessWidget {
  const AddExpensiveHeader({super.key});

  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;
    var textTheme = Theme.of(context).textTheme;
    return Container(
      color: colorScheme.surfaceBright,
      padding: EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(
              "Cancel",
              style: textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Text("Add Expense", style: textTheme.titleLarge),
          TextButton(
            onPressed: () {},
            child: Text(
              "Save",
              style: textTheme.titleMedium!.copyWith(
                color: colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
