import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_money/core/routing/route_name.dart';
import 'package:my_money/core/theme/app_colors.dart';
import 'package:my_money/presentation/features/auth/service/auth_service.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProfile = context.watch<AuthService>().userProfile;
    final currencyText =
        "${userProfile?.currency?.code ?? 'VND'} (${userProfile?.currency?.symbol ?? 'đ'})";

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),
            const _ProfileHeader(),
            const SizedBox(height: 24),
            const _StatsRow(),
            const SizedBox(height: 24),
            _buildSection(
              context,
              title: "GENERAL",
              children: [
                _SettingsTile(
                  icon: Icons.monetization_on_outlined,
                  iconColor: const Color(0xFF1DB65A),
                  iconBgColor: const Color(0xFFE8F5E9),
                  title: "Currency",
                  trailingText: currencyText,
                  onTap: () {},
                ),
                _SettingsTile(
                  icon: Icons.notifications_none_outlined,
                  iconColor: Colors.purple,
                  iconBgColor: const Color(0xFFF3E5F5),
                  title: "Notifications",
                  hasSwitch: true,
                  switchValue: false,
                  onChanged: (val) {},
                ),
                _SettingsTile(
                  icon: Icons.wb_sunny_outlined,
                  iconColor: const Color(0xFF1DB65A),
                  iconBgColor: const Color(0xFFE8F5E9),
                  title: "Appearance",
                  trailingText: "Light",
                  onTap: () {},
                  isLast: true,
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildSection(
              context,
              title: "SECURITY & DATA",
              children: [
                _SettingsTile(
                  icon: Icons.face_retouching_natural,
                  iconColor: const Color(0xFF1DB65A),
                  iconBgColor: const Color(0xFFE8F5E9),
                  title: "FaceID",
                  hasSwitch: true,
                  switchValue: true,
                  onChanged: (val) {},
                ),
                _SettingsTile(
                  icon: Icons.category_outlined,
                  iconColor: Colors.orange,
                  iconBgColor: const Color(0xFFFFF3E0),
                  title: "Manage Categories",
                  onTap: () {},
                ),
                _SettingsTile(
                  icon: Icons.download_outlined,
                  iconColor: Colors.cyan,
                  iconBgColor: const Color(0xFFE0F7FA),
                  title: "Export Data",
                  onTap: () {},
                  isLast: true,
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildSection(
              context,
              title: "SUPPORT",
              children: [
                _SettingsTile(
                  icon: Icons.help_outline,
                  iconColor: const Color(0xFF1DB65A),
                  iconBgColor: const Color(0xFFE8F5E9),
                  title: "Help Center",
                  trailingIcon: Icons.open_in_new,
                  onTap: () {},
                ),
                _SettingsTile(
                  icon: Icons.privacy_tip_outlined,
                  iconColor: Colors.blueGrey,
                  iconBgColor: const Color(0xFFECEFF1),
                  title: "Privacy Policy",
                  onTap: () {},
                  isLast: true,
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildLogoutButton(context),
            const SizedBox(height: 24),
            const Text(
              'App Version 1.0.2',
              style: TextStyle(color: AppColors.textHint, fontSize: 12),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppColors.textSecondary,
              letterSpacing: 1.2,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 15,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Column(children: children),
          ),
        ),
      ],
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: InkWell(
        onTap: () {
          context.read<AuthService>().logout();
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            color: const Color(0xFFFFEBEB),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.logout_rounded, color: Colors.red, size: 22),
              SizedBox(width: 10),
              Text(
                'Log Out',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    final userProfile = context.watch<AuthService>().userProfile;
    final fullName = userProfile != null
        ? '${userProfile.firstName} ${userProfile.lastName}'
        : 'User Name';
    final email = userProfile?.email ?? 'user@example.com';
    final avatarUrl =
        userProfile?.avatarUrl ??
        'https://ui-avatars.com/api/?name=${fullName.replaceAll(' ', '+')}&background=FEEBC8&color=black&size=128';

    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: CircleAvatar(
                radius: 58,
                backgroundColor: const Color(0xFFFEEBC8),
                backgroundImage: NetworkImage(avatarUrl),
              ),
            ),
            Positioned(
              bottom: 8,
              right: 8,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFF1DB65A),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const Icon(
                  Icons.edit_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          fullName,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          email,
          style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () => context.push(RouteName.EDIT_PROFILE_SCREEN),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1DB65A),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 52, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            elevation: 8,
            shadowColor: const Color(0xFF1DB65A).withOpacity(0.4),
          ),
          child: const Text(
            'Edit Profile',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    final userProfile = context.watch<AuthService>().userProfile;
    String memberSince = "N/A";
    if (userProfile?.createdAt != null) {
      try {
        final date = DateTime.parse(userProfile!.createdAt!);
        memberSince = date.year.toString();
      } catch (e) {
        memberSince = "N/A";
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: _buildStatCard(
              context,
              icon: Icons.calendar_today_rounded,
              value: memberSince,
              label: "MEMBER SINCE",
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _buildStatCard(
              context,
              icon: Icons.savings_outlined,
              value: "\$4,250",
              label: "TOTAL SAVED",
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFF1DB65A), size: 24),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: AppColors.textSecondary,
              letterSpacing: 0.8,
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;
  final String title;
  final String? trailingText;
  final IconData? trailingIcon;
  final bool hasSwitch;
  final bool switchValue;
  final ValueChanged<bool>? onChanged;
  final VoidCallback? onTap;
  final bool isLast;

  const _SettingsTile({
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
    required this.title,
    this.trailingText,
    this.trailingIcon,
    this.hasSwitch = false,
    this.switchValue = false,
    this.onChanged,
    this.onTap,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 6,
          ),
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          trailing: _buildTrailing(),
          onTap: onTap,
        ),
        if (!isLast)
          const Padding(
            padding: EdgeInsets.only(left: 68),
            child: Divider(height: 1, color: AppColors.dividerColor),
          ),
      ],
    );
  }

  Widget _buildTrailing() {
    if (hasSwitch) {
      return Transform.scale(
        scale: 0.8,
        child: Switch(
          value: switchValue,
          onChanged: onChanged,
          activeColor: Colors.white,
          activeTrackColor: const Color(0xFF1DB65A),
        ),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (trailingText != null)
          Text(
            trailingText!,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        const SizedBox(width: 4),
        Icon(
          trailingIcon ?? Icons.chevron_right_rounded,
          color: AppColors.textHint,
          size: 22,
        ),
      ],
    );
  }
}
