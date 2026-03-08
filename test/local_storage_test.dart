import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:my_money/core/dto/category.dart';
import 'package:my_money/core/dto/transaction.dart';
import 'package:my_money/core/dto/icon_data_adapter.dart';
import 'package:my_money/core/service/local_storage_service.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

// Mock PathProvider
class MockPathProviderPlatform extends Fake
    with MockPlatformInterfaceMixin
    implements PathProviderPlatform {
  @override
  Future<String?> getApplicationDocumentsPath() async {
    return '.';
  }
}

void main() {
  setUp(() async {
    PathProviderPlatform.instance = MockPathProviderPlatform();
    // Use in-memory Hive for testing
    Hive.init('.');
    // Register adapters
    if (!Hive.isAdapterRegistered(0))
      Hive.registerAdapter(TransactionAdapter());
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(CategoryAdapter());
    if (!Hive.isAdapterRegistered(200)) Hive.registerAdapter(IconDataAdapter());
  });

  tearDown(() async {
    await Hive.deleteFromDisk();
  });

  test('LocalStorageService saves and retrieves transactions', () async {
    // Open boxes manually as service does in init
    final tBox = await Hive.openBox<Transaction>('transactions_test');
    final cBox = await Hive.openBox<Category>('categories_test');

    final service = LocalStorageService();
    // Inject boxes manually if possible, or we need to use the service which uses its own internal boxes?
    // The service implementation uses:
    // _transactionBox = await Hive.openBox<Transaction>(transactionBoxName);
    // So if we init() the service, it will open the real box names.
    // Let's create a test-friendly init or just rely on the fact that we can call init().

    // Changing the service to accept box names or boxes would be better for testing,
    // but for now let's just use the real init() but with a different path (set in setUp Hive.init).

    await service
        .init(); // This will use 'transactions' and 'categories' boxes in the temp dir.

    final transaction = Transaction(
      id: '1',
      title: 'Test',
      amount: 100.0,
      date: DateTime.now(),
      category: 'Food',
      categoryIcon: 'food.png',
      note: 'Yummy',
    );

    await service.saveTransaction(transaction);
    final saved = service.getTransactions();

    expect(saved.length, 1);
    expect(saved.first.title, 'Test');
    expect(saved.first.amount, 100.0);

    await service.deleteTransaction('1');
    expect(service.getTransactions().isEmpty, true);
  });

  test(
    'LocalStorageService saves and retrieves categories with IconData',
    () async {
      final service = LocalStorageService();
      await service.init();

      const category = Category(
        categoryName: 'Tech',
        icon: Icons.computer,
        value: 1,
      );

      await service.saveCategory(category);
      final saved = service.getCategories();

      expect(saved.length, 1);
      expect(saved.first.categoryName, 'Tech');
      expect(saved.first.icon.codePoint, Icons.computer.codePoint);
    },
  );
}
