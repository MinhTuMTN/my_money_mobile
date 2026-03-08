import 'package:intl/intl.dart';

class DateUtil {
  static final _months = [
    "",
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December",
  ];

  static String getFormattedMonth(String input) {
    var month = _months[int.parse(input.split('/')[0])];
    var year = input.split('/')[1];

    return '$month $year';
  }

  static String formatDate(dynamic input) {
    var time = input is String ? DateTime.parse(input) : input;
    return DateFormat("dd/MM/yyyy HH:mm").format(time);
  }

  static String formatCurrency(num input) {
    var result = NumberFormat.currency(
      decimalDigits: 0,
      locale: 'vi_VN',
      symbol: 'đ',
    ).format(input);

    if (input > 0) {
      return '+ $result';
    }

    return result;
  }
}
