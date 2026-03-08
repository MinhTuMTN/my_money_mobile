import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'category.g.dart';

@HiveType(typeId: 1)
class Category {
  @HiveField(0)
  final String categoryName;
  @HiveField(1)
  final String icon;
  @HiveField(2)
  final int value;
  @HiveField(3)
  final String color;
  @HiveField(4)
  final String backgroundColor;

  const Category({
    required this.categoryName,
    required this.icon,
    required this.value,
    required this.color,
    required this.backgroundColor,
  });
}
