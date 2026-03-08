import 'package:flutter/material.dart';
import 'package:my_money/core/dto/transaction.dart';
import 'package:my_money/core/utils/date_util.dart';

class TransactionItem extends StatelessWidget {
  final Transaction transaction;

  const TransactionItem({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;
    var textTheme = Theme.of(context).textTheme;
    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceBright,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color.fromARGB(255, 226, 226, 226)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: Color(0xFFecfdf5),
          child: Image.network(transaction.categoryIcon, width: 24, height: 24),
        ),
        title: Text(
          transaction.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(DateUtil.formatDate(transaction.date)),
        trailing: Container(
          constraints: BoxConstraints(minWidth: 120),
          child: Text(
            DateUtil.formatCurrency(transaction.amount),
            textAlign: TextAlign.end,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: transaction.amount > 0 ? Colors.green : Colors.black,
            ),
          ),
        ),
        contentPadding: EdgeInsets.zero,
      ),
    );
  }
}
