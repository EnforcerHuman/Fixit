import 'package:fixit/features/Profile/presentation/bloc/user_details/user_details_bloc.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Greeting at the top of home.
///
/// The name used to be the string 'Melbin' baked into the widget, so every other
/// account saw his name. It now comes from the signed-in user, with a neutral
/// fallback while that loads.
class WelcomeWidget extends StatefulWidget {
  const WelcomeWidget({super.key});

  @override
  State<WelcomeWidget> createState() => _WelcomeWidgetState();
}

class _WelcomeWidgetState extends State<WelcomeWidget> {
  @override
  void initState() {
    super.initState();
    final UserDetailsBloc bloc = context.read<UserDetailsBloc>();
    if (bloc.state is! UserDetailsLoaded) {
      bloc.add(LoadUserDetails());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserDetailsBloc, UserDetailsState>(
      builder: (context, state) {
        final String name = state is UserDetailsLoaded
            ? state.user.name.trim().split(RegExp(r'\s+')).first
            : '';
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Welcome back',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: FixitColors.textSecondary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                name.isEmpty ? 'Hello' : name,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
        );
      },
    );
  }
}
