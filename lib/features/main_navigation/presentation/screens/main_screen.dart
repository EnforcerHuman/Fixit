import 'package:fixit/features/bookings/presentation/screens/all_bookings_screen.dart';
import 'package:fixit/features/chat/presentation/pages/conversation_list_screen.dart';
import 'package:fixit/features/home/presentation/screens/home_screen.dart';
import 'package:fixit/features/main_navigation/presentation/bloc/bottom_navigation_bloc/bottom_navigation_bloc_bloc.dart';
import 'package:fixit/features/main_navigation/presentation/bloc/bottom_navigation_bloc/bottom_navigation_bloc_event.dart';
import 'package:fixit/features/main_navigation/presentation/bloc/bottom_navigation_bloc/bottom_navigation_bloc_state.dart';
import 'package:fixit/features/service_provider/presentation/screen/search_by_location_screen.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/bottom_nav_bar.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MainNavigationBloc(),
      child: MainScreenContent(),
    );
  }
}

class MainScreenContent extends StatelessWidget {
  /// Four tabs, in the order of the bar. Profile is not a tab: the avatar in the
  /// home header pushes it, so it keeps its own back button and the bar keeps
  /// four equal items.
  final List<Widget> _pages = [
    HomeScreen(),
    const SearchByLocationScreen(),
    AllBookingsScreen(),
    const ConversationListScreen(),
  ];

  MainScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainNavigationBloc, MainNavigationState>(
      builder: (context, state) {
        final int index =
            state.selectedIndex.clamp(0, _pages.length - 1).toInt();
        return Scaffold(
          backgroundColor: FixitColors.canvas,
          body: _pages[index],
          bottomNavigationBar: BottomNavBar(
            selectedIndex: index,
            onItemTapped: (tapped) {
              context.read<MainNavigationBloc>().add(NavigateToIndex(tapped));
            },
          ),
        );
      },
    );
  }
}
