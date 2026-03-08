import 'package:flutter/material.dart';

class MonthNavigator extends StatelessWidget {
  const MonthNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(Icons.keyboard_arrow_left, size: 30),
        Row(
          children: [
            Icon(Icons.calendar_month, size: 20),
            SizedBox(width: 10),
            Text(
          "This month",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
          ],
        ),
        Icon(Icons.keyboard_arrow_right, size: 30),
      ],
    );
  }
}