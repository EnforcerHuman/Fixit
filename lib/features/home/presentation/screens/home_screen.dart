import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/Profile/presentation/bloc/user_details/user_details_bloc.dart';
import 'package:fixit/features/Profile/presentation/screens/profile_screen.dart';
import 'package:fixit/features/home/domain/usecases/home_screen_use_cases.dart';
import 'package:fixit/features/home/presentation/widgets/home_header.dart';
import 'package:fixit/features/service_provider/presentation/bloc/service_provider_bloc/service_provider_bloc.dart';
import 'package:fixit/features/services/presentation/bloc/services_bloc/services_bloc.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Home.
///
/// Same three data sources as before, no new reads: the services bloc and the
/// provider bloc feed the two rails, and the user details bloc feeds the
/// greeting and the avatar. The header, the rails and the trust strip are the
/// new design system; the navigation behind each tap is the same navigation the
/// screen already had.
class HomeScreen extends StatelessWidget {
  final HomeScreenUseCases useCases = HomeScreenUseCases();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FixitColors.canvas,
      body: SingleChildScrollView(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BlocBuilder<UserDetailsBloc, UserDetailsState>(
              builder: (context, state) {
                final String name =
                    state is UserDetailsLoaded ? state.user.name : '';
                return HomeHeader(
                  name: name,
                  onAvatarTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const ProfileScreen()),
                  ),
                  onSearchTap: () => useCases.navigateToServiceListing(context),
                );
              },
            ),
            const SizedBox(height: FixitSpace.space2),
            _servicesRail(context),
            _providersRail(context),
            _trustStrip(),
            const SizedBox(height: FixitSpace.space6),
          ],
        ),
      ),
    );
  }

  Widget _servicesRail(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FixitSectionHeader(
          title: 'What do you need?',
          actionLabel: 'View all',
          onAction: () => useCases.navigateToServiceListing(context),
          padding: const EdgeInsets.fromLTRB(
            FixitSpace.space5,
            FixitSpace.space5,
            FixitSpace.space5,
            FixitSpace.space3,
          ),
        ),
        SizedBox(
          height: 140,
          child: BlocBuilder<ServicesBloc, ServicesState>(
            builder: (context, state) {
              if (state is! ServicesLoaded || state.services.isEmpty) {
                return const _RailSkeleton(count: 3, width: 150, height: 104);
              }
              return ListView.separated(
                scrollDirection: Axis.horizontal,
                padding:
                    const EdgeInsets.symmetric(horizontal: FixitSpace.space5),
                itemCount: state.services.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(width: FixitSpace.space3),
                itemBuilder: (context, index) {
                  final service = state.services[index];
                  return _ServiceTile(
                    name: service.name,
                    imageUrl: service.imageUrl,
                    onTap: () => useCases.navigateToProfessionSpecificProvider(
                        context, service.name),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _providersRail(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FixitSectionHeader(
          title: 'Top pros near you',
          actionLabel: 'View all',
          onAction: () => useCases.navigateToServiceProviderListing(context),
          padding: const EdgeInsets.fromLTRB(
            FixitSpace.space5,
            FixitSpace.space4,
            FixitSpace.space5,
            FixitSpace.space3,
          ),
        ),
        SizedBox(
          height: 112,
          child: BlocBuilder<ServiceProviderBloc, ServiceProviderState>(
            builder: (context, state) {
              if (state is! ServiceProviderLoaded || state.providers.isEmpty) {
                return const _RailSkeleton(count: 2, width: 250, height: 96);
              }
              return ListView.separated(
                scrollDirection: Axis.horizontal,
                padding:
                    const EdgeInsets.symmetric(horizontal: FixitSpace.space5),
                itemCount: state.providers.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(width: FixitSpace.space3),
                itemBuilder: (context, index) {
                  final provider = state.providers[index];
                  return _ProCard(
                    name: provider['name'] ?? '',
                    area: provider['serviceArea'] ?? '',
                    onTap: () => useCases.navigateToProviderDetails(
                        context, provider['id']),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _trustStrip() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        FixitSpace.space5,
        FixitSpace.space5,
        FixitSpace.space5,
        0,
      ),
      child: FixitWash(
        padding: const EdgeInsets.symmetric(
          horizontal: FixitSpace.space2,
          vertical: FixitSpace.space4,
        ),
        child: const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _TrustItem(
              icon: Icons.verified_user_outlined,
              label: 'Verified pros',
            ),
            _TrustItem(
              icon: Icons.credit_card_outlined,
              label: 'Upfront hourly rate',
            ),
            _TrustItem(
              icon: Icons.chat_bubble_outline_rounded,
              label: 'Chat with your pro',
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceTile extends StatelessWidget {
  final String name;
  final String imageUrl;
  final VoidCallback onTap;

  const _ServiceTile({
    required this.name,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(FixitRadius.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ServicePhoto(
              serviceName: name,
              imageUrl: imageUrl,
              width: 150,
              height: 104,
            ),
            const SizedBox(height: FixitSpace.space2),
            Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: FixitType.bodyStrong.copyWith(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProCard extends StatelessWidget {
  final String name;
  final String area;
  final VoidCallback onTap;

  const _ProCard({
    required this.name,
    required this.area,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      child: FixitCard(
        padding: const EdgeInsets.all(FixitSpace.space3),
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                FixitAvatar(name: name, size: 44),
                const SizedBox(width: FixitSpace.space3),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FixitType.bodyStrong.copyWith(fontSize: 15),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        area,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FixitType.small.copyWith(
                          fontSize: 12.5,
                          color: FixitColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: FixitSpace.space2),
            Text(
              'View profile  →',
              style: FixitType.bodyStrong.copyWith(
                fontSize: 13,
                color: FixitColors.brand,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrustItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _TrustItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, size: 20, color: FixitColors.brand),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: FixitType.small.copyWith(
              fontSize: 11.5,
              height: 1.25,
              color: FixitColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

/// Three quiet blocks while a rail loads, the same shape as the real tiles so
/// the page does not jump when the data arrives.
class _RailSkeleton extends StatelessWidget {
  final int count;
  final double width;
  final double height;

  const _RailSkeleton({
    required this.count,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: FixitSpace.space5),
      itemCount: count,
      separatorBuilder: (_, __) => const SizedBox(width: FixitSpace.space3),
      itemBuilder: (_, __) => Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: FixitColors.border.withOpacity(0.55),
          borderRadius: BorderRadius.circular(FixitRadius.lg),
        ),
      ),
    );
  }
}
