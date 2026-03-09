import 'package:hive/hive.dart';
import 'package:my_money/core/constants/app_constants.dart';

part 'user_profile.g.dart';

@HiveType(typeId: 2)
class UserProfile {
  @HiveField(0)
  final String userId;
  @HiveField(1)
  final String firstName;
  @HiveField(2)
  final String lastName;
  @HiveField(3)
  final String email;
  @HiveField(4)
  final String? phoneNumber;
  @HiveField(5)
  final String gender;
  @HiveField(6)
  final DateTime? dateOfBirth;
  @HiveField(7)
  final String? avatarUrl;
  @HiveField(8)
  final Currency? currency;

  @HiveField(9)
  final String? createdAt;

  UserProfile({
    required this.userId,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    required this.gender,
    this.dateOfBirth,
    this.avatarUrl,
    this.currency = Currency.VND,
    this.createdAt,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      userId: json['userId'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      email: json['email'],
      phoneNumber: json['phoneNumber'],
      gender: json['gender'],
      dateOfBirth: json['dateOfBirth'] != null
          ? DateTime.parse(json['dateOfBirth'])
          : null,
      avatarUrl: json['avatarUrl'],
      currency: Currency.fromString(json['currency']),
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phoneNumber': phoneNumber,
      'gender': gender,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
      'avatarUrl': avatarUrl,
      'currency': currency?.name,
      'createdAt': createdAt,
    };
  }
}
