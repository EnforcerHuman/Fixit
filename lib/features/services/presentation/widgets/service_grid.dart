import 'dart:math' as math;

import 'package:fixit/features/services/data/model/services_model.dart';
import 'package:fixit/features/services/presentation/widgets/services.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// The shape of one service cell, worked out from the width the grid actually
/// gets.
///
/// The photo is two thirds of the cell width, and the cell height used to be a
/// fixed 158 while that was true. So the card overflowed as soon as the cell
/// grew: four columns on a 900dp window, three columns with a two-line name, and
/// the two-column search grid on a tablet, where a 488dp cell asked for a 322dp
/// photo inside a 158dp box. The cell height now follows from the cell width and
/// the photo has a ceiling, so the card is the same shape at every breakpoint.
@immutable
class ServiceGridMetrics {
  final int columns;
  final double cellWidth;
  final double photoHeight;
  final double extent;

  const ServiceGridMetrics({
    required this.columns,
    required this.cellWidth,
    required this.photoHeight,
    required this.extent,
  });

  /// The tallest a service photo may get. A wider window buys a wider picture,
  /// not a taller one.
  static const double maxPhotoHeight = 150;

  /// Gap between photo and name, and the lines the name may take.
  static const double labelGap = FixitSpace.space2;
  static const int labelLines = 2;
  static const double labelFontSize = 14;

  /// [contentWidth] is the width left for the cells, with the grid's own
  /// horizontal padding already taken out.
  factory ServiceGridMetrics.forWidth(
    BuildContext context,
    double contentWidth,
  ) {
    final int columns =
        contentWidth >= 900 ? 4 : (contentWidth >= 600 ? 3 : 2);
    final double cellWidth =
        (contentWidth - FixitSpace.md * (columns - 1)) / columns;
    final double photoHeight = math.min(cellWidth * 0.66, maxPhotoHeight);
    final double lineHeight = MediaQuery.textScalerOf(context)
            .scale(labelFontSize) *
        FixitType.bodyStrong.height!;
    return ServiceGridMetrics(
      columns: columns,
      cellWidth: cellWidth,
      photoHeight: photoHeight,
      extent: photoHeight + labelGap + lineHeight * labelLines,
    );
  }
}

/// The service grid. The catalogue and the search results both use this one, so
/// their arithmetic cannot drift apart again.
class ServiceGrid extends StatelessWidget {
  final List<ServicesModel> services;
  final void Function(ServicesModel service) onTap;
  final EdgeInsetsGeometry padding;

  const ServiceGrid({
    super.key,
    required this.services,
    required this.onTap,
    this.padding = const EdgeInsets.fromLTRB(
      FixitSpace.md,
      0,
      FixitSpace.md,
      FixitSpace.lg,
    ),
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final EdgeInsets resolved =
            padding.resolve(Directionality.of(context));
        final ServiceGridMetrics metrics = ServiceGridMetrics.forWidth(
          context,
          constraints.maxWidth - resolved.horizontal,
        );
        return GridView.builder(
          padding: padding,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: metrics.columns,
            crossAxisSpacing: FixitSpace.md,
            mainAxisSpacing: FixitSpace.space4,
            mainAxisExtent: metrics.extent,
          ),
          itemCount: services.length,
          itemBuilder: (context, index) => ServiceCard(
            serviceName: services[index].name,
            imageUrl: services[index].imageUrl,
            onTap: () => onTap(services[index]),
          ),
        );
      },
    );
  }
}
