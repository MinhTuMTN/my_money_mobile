import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:my_money/presentation/features/auth/service/auth_service.dart';

class EditProfileViewModel extends ChangeNotifier {
  final AuthService _authService;

  EditProfileViewModel(this._authService) {
    _initializeData();
  }

  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController dobController;

  DateTime? _selectedDate;
  DateTime? get selectedDate => _selectedDate;

  bool _isSaving = false;
  bool get isSaving => _isSaving;

  void _initializeData() {
    final userProfile = _authService.userProfile;
    nameController = TextEditingController(
      text: '${userProfile?.firstName ?? ''} ${userProfile?.lastName ?? ''}'
          .trim(),
    );
    emailController = TextEditingController(text: userProfile?.email ?? '');
    phoneController = TextEditingController(
      text: userProfile?.phoneNumber ?? '',
    );
    _selectedDate = userProfile?.dateOfBirth;
    dobController = TextEditingController(
      text: _selectedDate != null
          ? DateFormat('MM/dd/yyyy').format(_selectedDate!)
          : '',
    );
  }

  void updateSelectedDate(DateTime date) {
    _selectedDate = date;
    dobController.text = DateFormat('MM/dd/yyyy').format(date);
    notifyListeners();
  }

  Future<String?> saveProfile() async {
    _isSaving = true;
    notifyListeners();

    final fullName = nameController.text.trim();
    final names = fullName.split(' ');
    String firstName = names.first;
    String lastName = names.length > 1 ? names.sublist(1).join(' ') : '';

    final error = await _authService.updateProfile(
      firstName: firstName,
      lastName: lastName,
      phoneNumber: phoneController.text,
      dateOfBirth: _selectedDate,
    );

    _isSaving = false;
    notifyListeners();
    return error;
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    dobController.dispose();
    super.dispose();
  }
}
