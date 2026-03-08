import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_money/core/routing/route_name.dart';

class MainScreen extends StatefulWidget {
  final StatefulNavigationShell child;
  const MainScreen({super.key, required this.child});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final routes = [
    RouteName.HOME_SCREEN,
    RouteName.TRANSACTION_SCREEN,
    RouteName.STATISTIC_SCREEN,
    RouteName.PROFILE_SCREEN,
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    const iconData = [
      {'icon': Icons.home_outlined, 'label': 'Home'},
      {'icon': Icons.receipt_long_outlined, 'label': 'Transaction'},
      {'icon': Icons.trending_up_outlined, 'label': 'Statistic'},
      {'icon': Icons.person_outlined, 'label': 'Profile'},
    ];
    return Scaffold(
      body: widget.child,
      floatingActionButton: isKeyboardOpen
          ? null
          : FloatingActionButton(
              shape: const CircleBorder(),
              onPressed: () => context.push(RouteName.ADD_EXPENSE_SCREEN),
              backgroundColor: colorScheme.primary,
              child: Icon(Icons.add, color: Colors.white, size: 30),
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: AnimatedBottomNavigationBar.builder(
        itemCount: iconData.length,
        tabBuilder: (int index, bool isActive) {
          final color = isActive ? colorScheme.secondary : Color(0xFF9ca3af);
          return Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(iconData[index]['icon'] as IconData, color: color, size: 30),
              Text(
                iconData[index]['label'] as String,
                style: TextStyle(color: color, fontSize: 10),
              ),
            ],
          );
        },
        activeIndex: widget.child.currentIndex,
        splashColor: colorScheme.primary,
        splashSpeedInMilliseconds: 30,
        notchSmoothness: NotchSmoothness.softEdge,
        gapLocation: GapLocation.center,
        borderColor: Colors.grey,
        elevation: 4,
        onTap: (index) => setState(() => widget.child.goBranch(index)),
      ),
    );
  }
}
