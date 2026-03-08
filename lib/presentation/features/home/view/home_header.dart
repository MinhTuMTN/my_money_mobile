import 'package:flutter/material.dart';
import 'package:my_money/presentation/features/auth/service/auth_service.dart';
import 'package:provider/provider.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;
    var textTheme = Theme.of(context).textTheme;

    final userProfile = context.watch<AuthService>().userProfile;
    final fullName = userProfile != null
        ? '${userProfile.firstName} ${userProfile.lastName}'
        : 'User Name';
    final avatarUrl =
        userProfile?.avatarUrl ??
        'https://ui-avatars.com/api/?name=${fullName.replaceAll(' ', '+')}&background=FEEBC8&color=black&size=128';

    return Container(
      color: colorScheme.surfaceBright,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            spacing: 10,
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(avatarUrl),
                radius: 23,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome back",
                    style: textTheme.bodyMedium!.copyWith(fontSize: 12),
                  ),
                  Text(
                    fullName,
                    style: textTheme.titleMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Spacer(),
          Icon(
            Icons.notifications_outlined,
            color: colorScheme.onSurface,
            size: 33,
          ),
        ],
      ),
    );
  }
}
