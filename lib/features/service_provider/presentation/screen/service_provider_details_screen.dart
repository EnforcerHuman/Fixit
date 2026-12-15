import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/service_provider/domain/usecases/details_screen_use_cases.dart';
import 'package:fixit/features/service_provider/presentation/bloc/bloc/provider_stats_bloc.dart';
import 'package:fixit/features/service_provider/presentation/bloc/provider_details_bloc/provider_details_bloc.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// One pro: who they are, what they have done, and the way to book them.
///
/// Same blocs and the same booking call as before. The photo is the header; when
/// there is no photo the header falls back to the brand gradient with the
/// monogram, which is the same thing every other surface does.
class ServiceProviderDetailsScreen extends StatelessWidget {
  final String id;

  const ServiceProviderDetailsScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final ProviderDetailsScreenUseCases useCases =
        ProviderDetailsScreenUseCases();
    context.read<ProviderDetailsBloc>().add(GetProviderDetails(id));
    context.read<ProviderStatsBloc>().add(GetProviderStats(id));

    return Scaffold(
      backgroundColor: FixitColors.canvas,
      body: BlocBuilder<ProviderDetailsBloc, ProviderDetailsState>(
        builder: (context, state) {
          if (state is ProviderDetailsLoaded) {
            final ProviderStatsState stats =
                context.watch<ProviderStatsBloc>().state;
            return ProviderDetailBody(
              providerDetails: state.providerDetails,
              completedCount:
                  stats is ProviderStatsLoaded ? stats.count : 0,
              onBook: () => useCases.handleBookButtonPress(context, state),
            );
          }
          if (state is ProviderDetailsError) {
            return ProviderDetailErrorState(
              onBack: () => Navigator.of(context).maybePop(),
              onRetry: () => context
                  .read<ProviderDetailsBloc>()
                  .add(GetProviderDetails(id)),
            );
          }
          return const ProviderDetailLoadingState();
        },
      ),
    );
  }
}

/// The states around the content, kept public so the preview build can show
/// them without inventing a different version of them.
class ProviderDetailLoadingState extends StatelessWidget {
  const ProviderDetailLoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: FixitColors.canvas,
      body: FixitLoadingState(label: 'Loading profile'),
    );
  }
}

class ProviderDetailErrorState extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback? onRetry;

  const ProviderDetailErrorState({
    super.key,
    required this.onBack,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FixitColors.canvas,
      body: SafeArea(
        child: Column(
          children: [
            FixitPageHeader(title: 'Profile', onBack: onBack),
            Expanded(
              child: FixitErrorState(
                title: 'We could not load this profile',
                message: 'Check your connection and try again.',
                onRetry: onRetry,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The profile itself: header, stats, About when there is one, and Book.
class ProviderDetailBody extends StatelessWidget {
  final Map<String, dynamic> providerDetails;
  final int completedCount;
  final VoidCallback onBook;
  final VoidCallback? onBack;

  const ProviderDetailBody({
    super.key,
    required this.providerDetails,
    this.completedCount = 0,
    required this.onBook,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> p = providerDetails;
    final String name = (p['name'] ?? '').toString();
    final String area = (p['serviceArea'] ?? '').toString();
    final String imageUrl = (p['profileImage'] ?? '').toString();
    final String bio = (p['info'] ?? '').toString();

    return Column(
      children: [
        Expanded(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _Header(
                  name: name,
                  area: area,
                  imageUrl: imageUrl,
                  onBack: onBack ?? () => Navigator.of(context).maybePop(),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    FixitSpace.space5,
                    FixitSpace.space5,
                    FixitSpace.space5,
                    FixitSpace.space6,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _Stat(
                              icon: Icons.check_circle_outline_rounded,
                              label: 'Completed',
                              value: completedCount.toString(),
                            ),
                          ),
                          const SizedBox(width: FixitSpace.space3),
                          Expanded(
                            child: _Stat(
                              icon: Icons.access_time_rounded,
                              label: 'Experience',
                              value: (p['experience'] ?? '—').toString(),
                            ),
                          ),
                        ],
                      ),
                      if (bio.trim().isNotEmpty) ...[
                        const SizedBox(height: FixitSpace.space5),
                        Text(
                          'About',
                          style: FixitType.titleM.copyWith(fontSize: 17),
                        ),
                        const SizedBox(height: FixitSpace.space2),
                        Text(
                          bio,
                          style: FixitType.body.copyWith(
                            height: 1.5,
                            color: FixitColors.textSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Container(
            padding: const EdgeInsets.fromLTRB(
              FixitSpace.space5,
              FixitSpace.space3,
              FixitSpace.space5,
              FixitSpace.space3,
            ),
            decoration: const BoxDecoration(
              color: FixitColors.surface,
              border: Border(top: BorderSide(color: FixitColors.border)),
            ),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                onPressed: onBook,
                child: const Text('Book'),
              ),
            ),
          ),
        ),
      ],
    );
  }

}

class _Header extends StatefulWidget {
  final String name;
  final String area;
  final String imageUrl;
  final VoidCallback onBack;

  const _Header({
    required this.name,
    required this.area,
    required this.imageUrl,
    required this.onBack,
  });

  @override
  State<_Header> createState() => _HeaderState();
}

class _HeaderState extends State<_Header> {
  /// A URL that does not load is not a photo. The header drops to the short,
  /// centred version instead of holding a tall empty gradient for it.
  bool _photoFailed = false;

  @override
  Widget build(BuildContext context) {
    final String name = widget.name;
    final String area = widget.area;
    final String imageUrl = widget.imageUrl;
    final VoidCallback onBack = widget.onBack;
    final bool hasPhoto = imageUrl.trim().isNotEmpty && !_photoFailed;
    // A photo earns the taller header. Without one, a tall blue void is just a
    // tall blue void, so it is capped and the monogram sits centred in it.
    final double height = hasPhoto ? 320 : 240;

    return SizedBox(
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (hasPhoto)
            Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) {
                if (!_photoFailed) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (mounted) setState(() => _photoFailed = true);
                  });
                }
                return const _HeaderFallback();
              },
            )
          else
            const _HeaderFallback(),
          if (hasPhoto)
            // A wash so the name stays readable over any photo.
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x0003213B), Color(0xCC03213B)],
                  stops: [0.35, 1],
                ),
              ),
            ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                FixitSpace.gutter,
                FixitSpace.space2,
                FixitSpace.gutter,
                FixitSpace.space4,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                  if (hasPhoto) ...[
                    const Spacer(),
                    _NameRow(name: name, area: area, avatarSize: 56),
                  ] else
                    Expanded(
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            FixitAvatar(name: name, size: 64, onBrand: true),
                            const SizedBox(height: FixitSpace.space2),
                            Text(
                              name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: FixitType.titleXl.copyWith(
                                fontSize: 22,
                                color: Colors.white,
                              ),
                            ),
                            if (area.trim().isNotEmpty)
                              Text(
                                area,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FixitType.body.copyWith(
                                  fontSize: 13.5,
                                  color: FixitColors.onBrandMuted,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NameRow extends StatelessWidget {
  final String name;
  final String area;
  final double avatarSize;

  const _NameRow({
    required this.name,
    required this.area,
    required this.avatarSize,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        FixitAvatar(name: name, size: avatarSize, onBrand: true),
        const SizedBox(width: FixitSpace.space3),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: FixitType.titleXl.copyWith(
                  fontSize: 22,
                  color: Colors.white,
                ),
              ),
              if (area.trim().isNotEmpty)
                Text(
                  area,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FixitType.body.copyWith(
                    fontSize: 13.5,
                    color: FixitColors.onBrandMuted,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HeaderFallback extends StatelessWidget {
  const _HeaderFallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: FixitColors.heroGradient),
      child: const FixitDotGrid(),
    );
  }
}

class _Stat extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _Stat({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return FixitCard(
      padding: const EdgeInsets.all(FixitSpace.space3),
      child: Row(
        children: [
          FixitIconTile.soft(icon: icon, size: 38),
          const SizedBox(width: FixitSpace.space2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FixitType.titleM.copyWith(fontSize: 15),
                ),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FixitType.small.copyWith(
                    fontSize: 11.5,
                    color: FixitColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
