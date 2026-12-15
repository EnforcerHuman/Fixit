import 'package:fixit/features/services/data/model/services_model.dart';
import 'package:fixit/features/services/presentation/widgets/services.dart';
import 'package:flutter/material.dart';
import 'package:fixit/features/service_provider/presentation/screen/profession_specific_provider_screen.dart';

class SearchResultsGrid extends StatelessWidget {
  final List<ServicesModel> services;

  const SearchResultsGrid({super.key, required this.services});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.0,
        mainAxisSpacing: 16.0,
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
  }
}
