import 'package:fixit/common/common_widgets/cutom_app_bar.dart';
import 'package:fixit/features/Profile/presentation/bloc/user_details/user_details_bloc.dart';
import 'package:fixit/features/Profile/presentation/screens/about_us_screen.dart';
import 'package:fixit/features/Profile/presentation/screens/contact_us_screen.dart';
import 'package:fixit/features/Profile/presentation/screens/feedback_screen.dart';
import 'package:fixit/features/authentication/data/datasources/auth_local%20_data_service.dart';
import 'package:fixit/features/authentication/presentation/screens/sign_in_screen.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<UserDetailsBloc>().add(LoadUserDetails());
    return Scaffold(
      appBar: const CustomAppBar(title: 'Profile'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
              FixitSpace.md, FixitSpace.md, FixitSpace.md, FixitSpace.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ProfileHeader(),
              const SizedBox(height: FixitSpace.lg),
              _Section(
                title: 'Account',
                children: [
                  _OptionTile(
                    title: 'Feedback',
                    subtitle: 'Tell us how the app is working for you',
                    icon: Icons.rate_review_outlined,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (ctx) => ReviewForm()),
                    ),
                  ),
                  _OptionTile(
                    title: 'Log out',
                    subtitle: 'Sign out of this device',
                    icon: Icons.logout_rounded,
                    danger: true,
                    onTap: () => showDeleteConfirmationDialog(context, () async {
                      AuthLocalDataService.setLoginStatus(false);
                      Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                              builder: (ctx) => const LoginScreen()),
                          (route) => false);
                    }),
                  ),
                ],
              ),
              const SizedBox(height: FixitSpace.md),
              _Section(
                title: 'Support',
                children: [
                  _OptionTile(
                    title: 'Contact us',
                    subtitle: 'Questions about a booking',
                    icon: Icons.mail_outline_rounded,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (ctx) => const ContactUsScreen()),
                    ),
                  ),
                  _OptionTile(
                    title: 'About us',
                    subtitle: 'Who we are',
                    icon: Icons.info_outline_rounded,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (ctx) => const AboutUsScreen()),
                    ),
                  ),
                  _OptionTile(
                    title: 'Privacy policy',
                    subtitle: 'How your data is handled',
                    icon: Icons.shield_outlined,
                    onTap: _launchURL,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserDetailsBloc, UserDetailsState>(
      builder: (context, state) {
        if (state is UserDetailsLoaded) {
          final String name = state.user.name.trim().isEmpty
              ? 'Your account'
              : state.user.name.trim();
          final String email = state.user.email.trim();
          return Container(
            padding: const EdgeInsets.all(FixitSpace.md),
            decoration: BoxDecoration(
              color: FixitColors.surface,
              borderRadius: BorderRadius.circular(FixitRadius.lg),
              border: Border.all(color: FixitColors.border),
            ),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: FixitColors.brandSoft,
                    borderRadius: BorderRadius.circular(FixitRadius.lg),
                  ),
                  child: Text(
                    _initials(name),
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                      color: FixitColors.brand,
                    ),
                  ),
                ),
                const SizedBox(width: FixitSpace.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleLarge),
                      if (email.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(email,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 13,
                                color: FixitColors.textSecondary)),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          );
        }
        // Signed out, or the account read failed: say so instead of showing
        // either the old bare "DATA PROCESSING" text or an empty white card.
        final bool failed = state is UserDetailsError;
        return Container(
          padding: const EdgeInsets.all(FixitSpace.md),
          decoration: BoxDecoration(
            color: FixitColors.surface,
            borderRadius: BorderRadius.circular(FixitRadius.lg),
            border: Border.all(color: FixitColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: FixitColors.canvas,
                  borderRadius: BorderRadius.circular(FixitRadius.lg),
                ),
                child: const Icon(Icons.person_outline_rounded,
                    color: FixitColors.textMuted),
              ),
              const SizedBox(width: FixitSpace.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(failed ? 'Not signed in' : 'Loading your account',
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      failed
                          ? 'Sign in again to see your details and bookings.'
                          : 'One moment.',
                      style: const TextStyle(
                          fontSize: 13, color: FixitColors.textSecondary),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _initials(String name) {
    final List<String> parts =
        name.split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();
    return (parts.first.characters.first + parts.last.characters.first)
        .toUpperCase();
  }
}

class _Section extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _Section({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            title.toUpperCase(),
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: FixitColors.textMuted,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: FixitColors.surface,
            borderRadius: BorderRadius.circular(FixitRadius.lg),
            border: Border.all(color: FixitColors.border),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (int i = 0; i < children.length; i++) ...[
                if (i > 0) const Divider(height: 1, indent: 56),
                children[i],
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _OptionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  final bool danger;

  const _OptionTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    this.danger = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color fg = danger ? FixitColors.danger : FixitColors.textPrimary;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 20, color: danger ? fg : FixitColors.brand),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: fg,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    subtitle,
                    style: const TextStyle(
                        fontSize: 12.5, color: FixitColors.textMuted),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded,
                size: 20, color: FixitColors.textMuted),
          ],
        ),
      ),
    );
  }
}

void _launchURL() async {
  const url =
      'https://www.freeprivacypolicy.com/live/c18fd8e7-b179-4595-97c8-c137ec014c6f';
  // ignore: deprecated_member_use
  if (await canLaunch(url)) {
    // ignore: deprecated_member_use
    await launch(url);
  }
}

void showDeleteConfirmationDialog(
    BuildContext context, VoidCallback onConfirm) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Log out?'),
        content: const Text('You will need to sign in again to book a service.'),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              onConfirm();
            },
            child: const Text('Log out'),
          ),
        ],
      );
    },
  );
}
