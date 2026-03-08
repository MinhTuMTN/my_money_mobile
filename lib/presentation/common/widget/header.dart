import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  final Widget? leading;
  final Widget title;
  final Widget? trailing;
  final double? height;

  const Header({
    super.key,
    this.leading,
    required this.title,
    this.trailing,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final canBack = Navigator.canPop(context);

    final Widget defaultLeading = canBack
        ? IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          )
        : const SizedBox(width: 48);

    final Widget defaultTrailing = const SizedBox(width: 48);

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2E8A8A),
      ),
      height: height ?? 120,
      padding: EdgeInsets.only(
        top: 4,
        bottom: 12
      ),
      child: SafeArea(
        child: Stack(
          children: [
            Center(
              child: title,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  leading ?? defaultLeading,
                  trailing ?? defaultTrailing,
                ],
              )
            )
          ],
        ),
      ),
    );
  }
}
