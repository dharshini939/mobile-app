import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/formatters.dart';
import '../../data/repositories/mock_weavora_repository.dart';
import '../../shared/widgets/brand_badge.dart';

/// Phase 1 scaffold for the Weavora marketplace discovery tab.
class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const repository = MockWeavoraRepository();
    final products = repository.getProducts();
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const BrandBadge(),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Text(
            'Discover Handloom Craft',
            style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Phase 1 architecture ready — curated weave collections below.',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          ...products.map(
            (product) => Card(
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: ListTile(
                title: Text(product.title),
                subtitle: Text('${product.artisanName} • ${product.originRegion}'),
                trailing: Text(
                  AppFormatters.formatInr(product.priceInr),
                  style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
