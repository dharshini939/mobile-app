import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../data/repositories/mock_weavora_repository.dart';

/// Phase 1 scaffold for the interactive Weave Studio workspace.
class WeaveStudioScreen extends StatelessWidget {
  const WeaveStudioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const repository = MockWeavoraRepository();
    final patterns = repository.getPatterns();

    return Scaffold(
      appBar: AppBar(title: const Text('Weave Studio')),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppSpacing.md),
        itemCount: patterns.length,
        itemBuilder: (context, index) {
          final pattern = patterns[index];
          return Card(
            margin: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    pattern.name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${pattern.structure} • Warp ${pattern.warpCount} / Weft ${pattern.weftCount}',
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: pattern.palette
                        .map(
                          (color) => Container(
                            width: 24,
                            height: 24,
                            margin: const EdgeInsets.only(right: AppSpacing.xs),
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Theme.of(context).colorScheme.outline,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
