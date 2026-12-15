import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// A live style tile: every token and every shared component, rendered by the
/// running app rather than by a mockup. This is the page to check after a token
/// change, and it is what the design-system screenshots show.
///
/// Preview-only: it is not part of the shipped app.
class DesignSystemScreen extends StatelessWidget {
  const DesignSystemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FixitColors.canvas,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: FixitSpace.space10),
          children: [
            _Section(
              title: 'Colour',
              note: 'Brand ramp, neutrals, status. Body text is ink on canvas at '
                  '4.5:1 or better.',
              child: Column(
                children: [
                  _swatches(const [
                    ('brand-deep', FixitColors.brandDeep),
                    ('brand-ink', FixitColors.brandInk),
                    ('brand', FixitColors.brand),
                    ('brand-600', FixitColors.brand600),
                    ('brand-400', FixitColors.brand400),
                    ('brand-200', FixitColors.brand200),
                    ('brand-soft', FixitColors.brandSoft),
                  ]),
                  const SizedBox(height: FixitSpace.space3),
                  _swatches(const [
                    ('accent', FixitColors.accent),
                    ('cyan', FixitColors.cyan),
                    ('amber', FixitColors.amber),
                    ('canvas', FixitColors.canvas),
                    ('border', FixitColors.border),
                    ('ink-3', FixitColors.textMuted),
                    ('ink', FixitColors.textPrimary),
                  ]),
                  const SizedBox(height: FixitSpace.space3),
                  _swatches(const [
                    ('success', FixitColors.success),
                    ('warning', FixitColors.warning),
                    ('danger', FixitColors.danger),
                    ('success-soft', FixitColors.successSoft),
                    ('warning-soft', FixitColors.warningSoft),
                    ('danger-soft', FixitColors.dangerSoft),
                    ('surface', FixitColors.surface),
                  ]),
                ],
              ),
            ),
            _Section(
              title: 'Gradients',
              note: 'One hero gradient, one wash, one accent. Glass only for '
                  'chrome over the gradient.',
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: _gradientSwatch('hero', FixitColors.heroGradient)),
                      const SizedBox(width: FixitSpace.space3),
                      Expanded(child: _gradientSwatch('deep', FixitColors.deepGradient)),
                    ],
                  ),
                  const SizedBox(height: FixitSpace.space3),
                  Row(
                    children: [
                      Expanded(child: _gradientSwatch('aurora', FixitColors.auroraGradient)),
                      const SizedBox(width: FixitSpace.space3),
                      Expanded(child: _gradientSwatch('accent', FixitColors.accentGradient)),
                    ],
                  ),
                  const SizedBox(height: FixitSpace.space3),
                  FixitHero(
                    padding: const EdgeInsets.all(FixitSpace.space4),
                    child: Row(
                      children: [
                        const FixitBrandChip(),
                        const Spacer(),
                        FixitGlass(
                          radius: FixitRadius.pill,
                          padding: const EdgeInsets.symmetric(
                            horizontal: FixitSpace.space3,
                            vertical: 6,
                          ),
                          child: Text(
                            'Glass on gradient',
                            style: FixitType.small.copyWith(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            _Section(
              title: 'Type',
              note: 'One display size per screen. Body is 15 at 1.45. The '
                  'smallest is 11 and only for overlines.',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Display 30 / 700', style: FixitType.overline),
                  Text('What needs fixing today?',
                      style: FixitType.display.copyWith(fontSize: 28)),
                  const SizedBox(height: FixitSpace.space3),
                  Text('Title XL 24 / 700', style: FixitType.overline),
                  Text('Electrician', style: FixitType.titleXl),
                  const SizedBox(height: FixitSpace.space3),
                  Text('Title L 20 / 700', style: FixitType.overline),
                  Text('Top pros near you', style: FixitType.titleL),
                  const SizedBox(height: FixitSpace.space3),
                  Text('Title M 16 / 600', style: FixitType.overline),
                  Text('AC service - Sreejith K', style: FixitType.titleM),
                  const SizedBox(height: FixitSpace.space3),
                  Text('Body 15 / 400', style: FixitType.overline),
                  Text(
                    'An electrician arrives at the slot you pick. Hourly rate is '
                    'shown before you confirm.',
                    style: FixitType.body,
                  ),
                  const SizedBox(height: FixitSpace.space3),
                  Text('Small 13 / 400', style: FixitType.overline),
                  Text('Kakkanad, Kochi - tomorrow, 10:00 AM',
                      style: FixitType.small),
                  const SizedBox(height: FixitSpace.space3),
                  Text('Label 12 / 600', style: FixitType.overline),
                  Text('View all', style: FixitType.label),
                  const SizedBox(height: FixitSpace.space3),
                  Text('Overline 11 / 700', style: FixitType.overline),
                ],
              ),
            ),
            _Section(
              title: 'Radii and elevation',
              note: 'Three radii in use, three shadows.',
              child: Column(
                children: [
                  Row(
                    children: const [
                      _RadiusBox(label: '8 small', radius: FixitRadius.sm),
                      SizedBox(width: FixitSpace.space2),
                      _RadiusBox(label: '12 control', radius: FixitRadius.md),
                      SizedBox(width: FixitSpace.space2),
                      _RadiusBox(label: '16 card', radius: FixitRadius.lg),
                      SizedBox(width: FixitSpace.space2),
                      _RadiusBox(label: '20 sheet', radius: FixitRadius.xl),
                    ],
                  ),
                  const SizedBox(height: FixitSpace.space4),
                  Row(
                    children: const [
                      Expanded(
                        child: _ElevationBox(label: '1 card', shadow: FixitElevation.cards),
                      ),
                      SizedBox(width: FixitSpace.space2),
                      Expanded(
                        child: _ElevationBox(
                            label: '2 floating', shadow: FixitElevation.floating),
                      ),
                      SizedBox(width: FixitSpace.space2),
                      Expanded(
                        child: _ElevationBox(
                            label: '3 sheet', shadow: FixitElevation.sheets),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            _Section(
              title: 'Components',
              note: 'Buttons, inputs, chips, cards, rows, navigation.',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: FixitButton('Check availability', onPressed: () {}),
                      ),
                      const SizedBox(width: FixitSpace.space2),
                      Expanded(
                        child: FixitButton.secondary('Not now', onPressed: () {}),
                      ),
                    ],
                  ),
                  const SizedBox(height: FixitSpace.space3),
                  Row(
                    children: [
                      FixitButton.ghost('View all', onPressed: () {}),
                      const SizedBox(width: FixitSpace.space3),
                      FixitButton.danger('Cancel booking', onPressed: () {}),
                    ],
                  ),
                  const SizedBox(height: FixitSpace.space4),
                  FixitSearchField(
                    controller: TextEditingController(),
                    hint: 'Try "AC repair" or "plumber"',
                    onBrand: true,
                  ),
                  const SizedBox(height: FixitSpace.space4),
                  FixitField(
                    controller: TextEditingController(),
                    label: 'Email',
                    hint: 'you@example.com',
                    icon: Icons.mail_outline_rounded,
                  ),
                  const SizedBox(height: FixitSpace.space4),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: const [
                      FixitStatusChip('Pending', tone: FixitStatusTone.warning, dot: true),
                      FixitStatusChip('Accepted', tone: FixitStatusTone.success, dot: true),
                      FixitPill('Sreejith K'),
                      FixitStatusChip('Cancelled', tone: FixitStatusTone.danger, dot: true),
                      FixitStatusChip('Completed'),
                      FixitRatingChip(4.8),
                    ],
                  ),
                  const SizedBox(height: FixitSpace.space4),
                  FixitCard(
                    child: Row(
                      children: [
                        const FixitIconTile.brand(
                          icon: Icons.edit_rounded,
                          size: 52,
                        ),
                        const SizedBox(width: FixitSpace.space3),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('NEXT VISIT', style: FixitType.overline),
                              const SizedBox(height: 2),
                              Text('AC service & gas top-up',
                                  style: FixitType.titleM),
                              const SizedBox(height: 4),
                              Text('Tomorrow - 10:00 AM',
                                  style: FixitType.small),
                            ],
                          ),
                        ),
                        const FixitPill('Sreejith K'),
                      ],
                    ),
                  ),
                  const SizedBox(height: FixitSpace.space4),
                  FixitListGroup(
                    title: 'Account',
                    children: [
                      FixitListRow(
                        title: 'Feedback',
                        subtitle: 'Tell us how the app is working for you',
                        icon: Icons.rate_review_outlined,
                        onTap: () {},
                      ),
                      FixitListRow(
                        title: 'Log out',
                        subtitle: 'Sign out of this device',
                        icon: Icons.logout_rounded,
                        danger: true,
                        onTap: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: FixitSpace.space4),
                  Row(
                    children: const [
                      FixitAvatar(name: 'Melbin Babu', size: 48),
                      SizedBox(width: FixitSpace.space3),
                      FixitAvatar(name: 'Sreejith K', size: 40),
                      SizedBox(width: FixitSpace.space3),
                      FixitAvatar(name: 'Anand', size: 32),
                    ],
                  ),
                  const SizedBox(height: FixitSpace.space4),
                  FixitBottomNav(selectedIndex: 0, onSelected: (_) {}),
                ],
              ),
            ),
            _Section(
              title: 'States',
              note: 'Empty, loading and error, the same on every screen.',
              child: Column(
                children: [
                  FixitWash(
                    child: const FixitEmptyState(
                      icon: Icons.inbox_rounded,
                      title: 'No bookings yet',
                      message: 'Book a service and it will show up here.',
                    ),
                  ),
                  const SizedBox(height: FixitSpace.space3),
                  const FixitSkeletonRail(height: 96, width: 96),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _swatches(List<(String, Color)> items) {
    return Row(
      children: [
        for (int i = 0; i < items.length; i++) ...[
          if (i > 0) const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: items[i].$2,
                    borderRadius: BorderRadius.circular(FixitRadius.sm),
                    border: Border.all(color: FixitColors.border),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  items[i].$1,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FixitType.small.copyWith(fontSize: 9.5),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _gradientSwatch(String label, Gradient gradient) {
    return Container(
      height: 64,
      padding: const EdgeInsets.all(FixitSpace.space2),
      alignment: Alignment.bottomLeft,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(FixitRadius.md),
      ),
      child: Text(
        label,
        style: FixitType.small.copyWith(color: Colors.white, fontSize: 11),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final String note;
  final Widget child;

  const _Section({
    required this.title,
    required this.note,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        FixitSpace.gutter,
        FixitSpace.space5,
        FixitSpace.gutter,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: FixitType.titleL.copyWith(fontSize: 18)),
          const SizedBox(height: 2),
          Text(note, style: FixitType.small),
          const SizedBox(height: FixitSpace.space3),
          child,
        ],
      ),
    );
  }
}

class _RadiusBox extends StatelessWidget {
  final String label;
  final double radius;
  const _RadiusBox({required this.label, required this.radius});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            height: 48,
            decoration: BoxDecoration(
              color: FixitColors.brandSoft,
              borderRadius: BorderRadius.circular(radius),
            ),
          ),
          const SizedBox(height: 4),
          Text(label, style: FixitType.small.copyWith(fontSize: 9.5)),
        ],
      ),
    );
  }
}

class _ElevationBox extends StatelessWidget {
  final String label;
  final List<BoxShadow> shadow;
  const _ElevationBox({required this.label, required this.shadow});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 48,
          decoration: BoxDecoration(
            color: FixitColors.surface,
            borderRadius: BorderRadius.circular(FixitRadius.md),
            boxShadow: shadow,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: FixitType.small.copyWith(fontSize: 9.5)),
      ],
    );
  }
}
