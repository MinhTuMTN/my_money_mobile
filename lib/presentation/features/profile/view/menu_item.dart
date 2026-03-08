import 'package:flutter/material.dart';

class MenuItem extends StatelessWidget {
  final IconData iconData;
  final String title;
  final Color color;
  final bool hasTrailingArrow;
  final VoidCallback? onTap;

  const MenuItem({
    super.key,
    required this.iconData,
    required this.title,
    this.color = Colors.black,
    this.hasTrailingArrow = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
      ),
      margin: EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: Icon(iconData, color: color),
        title: Text(title, style: TextStyle(color: color)),
        trailing: (hasTrailingArrow)
            ? Icon(Icons.arrow_forward_ios, color: color)
            : null,
        onTap: onTap,
      ),
    );
  }
}
