import 'package:hive/hive.dart';

part 'app_constants.g.dart';

@HiveType(typeId: 3)
enum Currency {
  @HiveField(0)
  VND,
  @HiveField(1)
  USD;

  String get symbol {
    switch (this) {
      case Currency.VND:
        return 'đ';
      case Currency.USD:
        return '\$';
    }
  }

  String get code {
    switch (this) {
      case Currency.VND:
        return 'VND';
      case Currency.USD:
        return 'USD';
    }
  }

  static Currency fromString(String? value) {
    if (value == null) return Currency.VND;
    return Currency.values.firstWhere(
      (e) => e.name == value.toUpperCase(),
      orElse: () => Currency.VND,
    );
  }
}
