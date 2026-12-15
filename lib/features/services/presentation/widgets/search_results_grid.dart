import 'package:fixit/features/services/data/model/services_model.dart';
import 'package:fixit/features/services/presentation/widgets/service_grid.dart';
import 'package:fixit/features/service_provider/presentation/screen/profession_specific_provider_screen.dart';
import 'package:flutter/material.dart';

class SearchResultsGrid extends StatelessWidget {
  final List<ServicesModel> services;

  const SearchResultsGrid({super.key, required this.services});

  @override
  Widget build(BuildContext context) {
    return ServiceGrid(
      services: services,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      onTap: (service) {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (ctx) => ProfessionSpecificProviderScreen(
            profession: service.name,
          ),
        ));
      },
    );
  }
}
