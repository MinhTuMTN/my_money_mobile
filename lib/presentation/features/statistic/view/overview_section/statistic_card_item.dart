import 'package:flutter/material.dart';

class StatisticCardItem extends StatelessWidget {
  final bool isIncome;
  final bool isIncrese;
  final String value;
  final bool isSelected;
  final VoidCallback? onTap;

  const StatisticCardItem({
    super.key,
    required this.isIncome,
    required this.isIncrese,
    required this.value,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? colorScheme.surfaceContainer : Colors.white,
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(10.0),
        ),
        padding: EdgeInsets.symmetric(horizontal: 14.0, vertical: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconCircleBorder(
                  iconData: isIncome ? Icons.trending_down : Icons.trending_up,
                  size: 18.0,
                  iconColor: isSelected ? colorScheme.surfaceContainer : Color(0xFF5C5C5C),
                  borderColor: isSelected ? colorScheme.surfaceContainer : Color(0xFF5C5C5C),
                ),
                SizedBox(width: 6.0),
                Text(isIncome ? "Income" : "Expense", style: TextStyle(fontSize: 14)),
                SizedBox(width: 9.0),
                IconCircleBorder(
                  iconData: _getRightIcon(),
                  size: 20.0,
                  borderWidth: 3.0,
                  borderRadius: 5.0,
                  iconColor: _getIconColor(),
                  borderColor: _getBorderColor(),
                ),
              ],
            ),
            SizedBox(height: 12.0),
            Text(
              "${value}VND",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getRightIcon() {
    if (isIncome) {
      return isIncrese ? Icons.arrow_upward : Icons.arrow_downward;
    } else {
      return isIncrese ? Icons.arrow_downward : Icons.arrow_upward;
    }
  }

  Color _getIconColor() {
    if (isIncome) {
      return isIncrese ?  Color(0xFF2cc553): Color(0xFFfa4f16);
    }
    return isIncrese ? Color(0xFFfa4f16) : Color(0xFF2cc553);
  }

  Color _getBorderColor() {
    if (isIncome) {
      return isIncrese ? Color(0xFFf0fbf3): Color(0xfffef2ee);
    }
    return isIncrese ? Color(0xfffef2ee): Color(0xFFf0fbf3);
  }
}

class IconCircleBorder extends StatelessWidget {
  final IconData iconData;
  final double size;
  final double borderWidth;
  final Color borderColor;
  final Color iconColor;
  final double borderRadius;
  final Color color;

  const IconCircleBorder({
    super.key,
    required this.iconData,
    this.size = 24.0,
    this.borderWidth = 2.0,
    this.borderColor = Colors.black,
    this.iconColor = Colors.white,
    this.borderRadius = 50.0,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borderColor, width: borderWidth),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Center(
        child: Icon(iconData, size: size - borderWidth * 2, color: iconColor),
      ),
    );
  }
}
