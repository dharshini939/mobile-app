import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../data/repositories/mock_weavora_repository.dart';

/// Phase 1 scaffold for browsing verified weaver clusters and artisans.
class ArtisansScreen extends StatelessWidget {
  const ArtisansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const repository = MockWeavoraRepository();
    final artisans = repository.getArtisans();

    return Scaffold(
      appBar: AppBar(title: const Text('Artisans & Clusters')),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppSpacing.md),
        itemCount: artisans.length,
        itemBuilder: (context, index) {
          final artisan = artisans[index];
          return Card(
            margin: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.auto_awesome)),
              title: Text(artisan.name),
              subtitle: Text('${artisan.cluster} • ${artisan.craftSpecialty}'),
              trailing: Text('${artisan.rating.toStringAsFixed(1)} ★'),
            ),
          );
        },
      ),
    );
  }
}
