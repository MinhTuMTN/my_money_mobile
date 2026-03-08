import 'package:flutter/material.dart';
import 'package:my_money/core/dto/transaction.dart';
import 'package:my_money/core/utils/date_util.dart';
import 'package:my_money/presentation/features/transaction/view/transaction_item.dart';

class ListTransactionByMonth extends StatelessWidget {
  final String month;
  final List<Transaction> transactions;

  const ListTransactionByMonth({
    super.key,
    required this.month,
    required this.transactions,
  });

  @override
  Widget build(BuildContext context) {
    var monthText = DateUtil.getFormattedMonth(month);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          monthText,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          textAlign: TextAlign.start,
        ),
        const Divider(),
        ListView.builder(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: transactions.length,
          itemBuilder: (context, index) {
            final transaction = transactions[index];
            return TransactionItem(transaction: transaction);
          },
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
