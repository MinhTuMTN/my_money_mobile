// import 'package:flutter/material.dart';
// import 'package:my_money/core/dto/category.dart';

// class CategoryTabView extends StatelessWidget {
//   const CategoryTabView({super.key});

//   static const List<Category> _categories = [
//     Category(icon: Icons.all_inclusive, categoryName: "All", value: 0),
//     Category(icon: Icons.flight, categoryName: "Travel", value: 1),
//     Category(
//       icon: Icons.emoji_food_beverage,
//       categoryName: "Food & Drink",
//       value: 2,
//     ),
//     Category(
//       icon: Icons.local_gas_station,
//       categoryName: "Transport",
//       value: 3,
//     ),
//     Category(icon: Icons.shopping_cart, categoryName: "Shopping", value: 4),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     var colorScheme = Theme.of(context).colorScheme;

//     return DefaultTabController(
//       length: _categories.length,
//       child: Column(
//         children: [
//           // TabBar (scrollable)
//           TabBar(
//             isScrollable: true,
//             tabAlignment: TabAlignment.start,
//             padding: EdgeInsets.zero,
//             labelPadding: const EdgeInsets.symmetric(horizontal: 16),
//             unselectedLabelColor: Colors.black54,
//             labelColor: colorScheme.primary,
//             indicatorColor: colorScheme.primary,
//             indicatorWeight: 4, // underline thickness
//             labelStyle: const TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: 18,
//             ),
//             dividerColor: Colors.transparent,
//             indicatorSize: TabBarIndicatorSize.label,
//             tabs: _categories.map((c) => Tab(text: c.categoryName)).toList(),
//             onTap: (value) => {print(value)},
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class CategoryTabView extends StatelessWidget {
  const CategoryTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
