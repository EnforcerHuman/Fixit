import 'package:fixit/common/ui/fixit_ui.dart';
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

/// Profile.
///
/// Reached from the avatar in the home header rather than from the bottom bar,
/// so it carries its own back button. Every action below is the same action it
/// was before: the same screens, the same sign-out, the same privacy URL.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<UserDetailsBloc>().add(LoadUserDetails());
    return Scaffold(
      backgroundColor: FixitColors.canvas,
      body: SingleChildScrollView(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ProfileHeader(onBack: () => Navigator.of(context).maybePop()),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                FixitSpace.space5,
                FixitSpace.space5,
                FixitSpace.space5,
                FixitSpace.space8,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FixitListGroup(
                    title: 'Account',
                    children: [
                      FixitListRow(
                        title: 'Feedback',
                        subtitle: 'Tell us how the app is working for you',
                        icon: Icons.rate_review_outlined,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (ctx) => ReviewForm()),
                        ),
                      ),
                      FixitListRow(
                        title: 'Log out',
                        subtitle: 'Sign out of this device',
                        icon: Icons.logout_rounded,
                        danger: true,
                        onTap: () => showDeleteConfirmationDialog(
                            context, () async {
                          AuthLocalDataService.setLoginStatus(false);
                          Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(
                                  builder: (ctx) => const LoginScreen()),
                              (route) => false);
                        }),
                      ),
                    ],
                  ),
                  const SizedBox(height: FixitSpace.space5),
                  FixitListGroup(
                    title: 'Support',
                    children: [
                      FixitListRow(
                        title: 'Contact us',
                        subtitle: 'Questions about a booking',
                        icon: Icons.mail_outline_rounded,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (ctx) => const ContactUsScreen()),
                        ),
                      ),
                      FixitListRow(
                        title: 'About us',
                        subtitle: 'Who we are',
                        icon: Icons.info_outline_rounded,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (ctx) => const AboutUsScreen()),
                        ),
                      ),
                      FixitListRow(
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
          ],
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final VoidCallback onBack;

  const _ProfileHeader({required this.onBack});

  @override
  Widget build(BuildContext context) {
    return FixitHero(
      padding: const EdgeInsets.fromLTRB(
        FixitSpace.gutter,
        FixitSpace.space2,
        FixitSpace.gutter,
        FixitSpace.space6,
      ),
      bottomRadius: FixitRadius.nav,
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: onBack,
                  child: FixitGlass(
                    radius: FixitRadius.md,
                    padding: EdgeInsets.zero,
                    child: const SizedBox(
                      width: 40,
                      height: 40,
                      child: Icon(
                        Icons.chevron_left_rounded,
                        size: 24,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: FixitSpace.space3),
                Text(
                  'Profile',
                  style: FixitType.titleM.copyWith(
                    fontSize: 19,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: FixitSpace.space5),
            BlocBuilder<UserDetailsBloc, UserDetailsState>(
              builder: (context, state) {
                final bool loaded = state is UserDetailsLoaded;
                final String name = loaded && state.user.name.trim().isNotEmpty
                    ? state.user.name.trim()
                    : '';
                final String email = loaded ? state.user.email.trim() : '';
                final bool failed = state is UserDetailsError;
                return Row(
                  children: [
                    if (name.isEmpty)
                      FixitGlass(
                        radius: FixitRadius.pill,
                        padding: EdgeInsets.zero,
                        child: const SizedBox(
                          width: 64,
                          height: 64,
                          child: Icon(
                            Icons.person_rounded,
                            size: 30,
                            color: Colors.white,
                          ),
                        ),
                      )
                    else
                      FixitAvatar(
                        name: name,
                        size: 64,
                        onBrand: true,
                        showRing: true,
                      ),
                    const SizedBox(width: FixitSpace.space4),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name.isEmpty
                                ? (failed ? 'Not signed in' : 'Your account')
                                : name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FixitType.titleXl.copyWith(
                              fontSize: 23,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            email.isEmpty
                                ? (failed
                                    ? 'Sign in again to see your details.'
                                    : 'One moment.')
                                : email,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FixitType.body.copyWith(
                              fontSize: 14,
                              color: FixitColors.onBrandMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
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
