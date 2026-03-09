import 'package:hive_flutter/hive_flutter.dart';
import 'package:my_money/core/dto/category.dart';
import 'package:my_money/core/dto/transaction.dart';
import 'package:my_money/core/dto/user_profile.dart';
import 'package:my_money/core/constants/app_constants.dart';

class LocalStorageService {
  static const String transactionBoxName = 'transactions';
  static const String categoryBoxName = 'categories';
  static const String profileBoxName = 'profile';

  late Box<Transaction> _transactionBox;
  late Box<Category> _categoryBox;
  late Box<UserProfile> _profileBox;

  Future<void> init() async {
    // Register adapters before opening boxes
    Hive.registerAdapter(CurrencyAdapter());
    Hive.registerAdapter(TransactionAdapter());
    Hive.registerAdapter(CategoryAdapter());
    Hive.registerAdapter(UserProfileAdapter());

    // Open boxes
    _transactionBox = await Hive.openBox<Transaction>(transactionBoxName);
    _categoryBox = await Hive.openBox<Category>(categoryBoxName);
    _profileBox = await Hive.openBox<UserProfile>(profileBoxName);
  }

  // Transactions
  List<Transaction> getTransactions() {
    return _transactionBox.values.toList();
  }

  Future<void> saveTransaction(Transaction transaction) async {
    await _transactionBox.put(transaction.id, transaction);
  }

  Future<void> deleteTransaction(String id) async {
    await _transactionBox.delete(id);
  }

  // Categories
  List<Category> getCategories() {
    return _categoryBox.values.toList();
  }

  Future<void> saveCategory(Category category) async {
    // Assuming categoryName is unique or we use auto-increment keys.
    // For now, using name as key or just add.
    // If we want to retrieve by key, we should specify it.
    await _categoryBox.add(category);
  }

  // Profile
  UserProfile? getUserProfile() {
    return _profileBox.get('current_user');
  }

  Future<void> saveUserProfile(UserProfile profile) async {
    await _profileBox.put('current_user', profile);
  }

  Future<void> clearUserProfile() async {
    await _profileBox.delete('current_user');
  }
}
