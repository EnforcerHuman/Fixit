import 'package:fixit/features/services/data/model/services_model.dart';
import 'package:fixit/features/services/presentation/widgets/services.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

import 'package:fixit/features/service_provider/presentation/screen/profession_specific_provider_screen.dart';

class ServiceListingGrid extends StatelessWidget {
  final List<ServicesModel> services;

  const ServiceListingGrid({super.key, required this.services});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final int columns = constraints.maxWidth >= 900
            ? 4
            : constraints.maxWidth >= 600
                ? 3
                : 2;
        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(
              FixitSpace.md, 0, FixitSpace.md, FixitSpace.lg),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: FixitSpace.md,
            mainAxisSpacing: FixitSpace.space4,
            mainAxisExtent: 158,
          ),
          itemCount: services.length,
          itemBuilder: (context, index) {
            return ServiceCard(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (ctx) => ProfessionSpecificProviderScreen(
                    profession: services[index].name,
                  ),
                ));
              },
              serviceName: services[index].name,
              imageUrl: services[index].imageUrl,
            );
          },
        );
      },
    );
  }
}
