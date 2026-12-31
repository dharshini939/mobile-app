import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/textile_product.dart';
import '../../data/repositories/mock_weavora_repository.dart';
import '../../shared/widgets/brand_badge.dart';
import '../../shared/widgets/craft_stat_pill.dart';
import '../../shared/widgets/section_header.dart';
import '../../shared/widgets/weave_pattern_painter.dart';
import 'product_detail_screen.dart';

/// Editorial Discover marketplace screen with hero carousel, live search,
/// category filters, and handloom creation cards.
class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({
    super.key,
    required this.selectedCategory,
    required this.onCategoryChanged,
    required this.savedProductIds,
    required this.onToggleSaved,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onOpenMenu,
    required this.onOpenQuickMenu,
    required this.onOpenStudio,
  });

  final String selectedCategory;
  final ValueChanged<String> onCategoryChanged;
  final Set<String> savedProductIds;
  final ValueChanged<String> onToggleSaved;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenMenu;
  final VoidCallback onOpenQuickMenu;
  final VoidCallback onOpenStudio;

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final MockWeavoraRepository _repository = const MockWeavoraRepository();
  final TextEditingController _searchController = TextEditingController();
  final PageController _heroController = PageController(viewportFraction: 0.92);

  String _searchQuery = '';
  int _heroPage = 0;

  @override
  void dispose() {
    _searchController.dispose();
    _heroController.dispose();
    super.dispose();
  }

  List<TextileProduct> get _filteredProducts {
    final products = _repository.getProducts();
    return products.where((product) {
      final matchesCategory = widget.selectedCategory == 'All Crafts' ||
          product.category == widget.selectedCategory;
      final q = _searchQuery.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          product.title.toLowerCase().contains(q) ||
          product.originRegion.toLowerCase().contains(q) ||
          product.artisanName.toLowerCase().contains(q) ||
          product.fabricMaterial.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void _openProductDetail(TextileProduct product) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProductDetailScreen(
          product: product,
          isSaved: widget.savedProductIds.contains(product.id),
          onToggleSaved: () => widget.onToggleSaved(product.id),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final featured =
        _repository.getProducts().where((p) => p.isFeatured).toList();
    final filtered = _filteredProducts;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Navigation Menu',
          onPressed: widget.onOpenMenu,
          icon: const Icon(Icons.menu_rounded),
        ),
        title: const BrandBadge(),
        actions: [
          IconButton(
            tooltip: 'Quick Navigation',
            onPressed: widget.onOpenQuickMenu,
            icon: const Icon(Icons.apps_rounded),
          ),
          IconButton(
            tooltip: widget.isDarkMode ? 'Light Theme' : 'Dark Theme',
            onPressed: widget.onToggleTheme,
            icon: Icon(
              widget.isDarkMode
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.xl),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.xs,
              AppSpacing.md,
              AppSpacing.md,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Curated Handloom\nCraft & Loom Stories',
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Search silk, ikat, khadi, or artisan cluster...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                            icon: const Icon(Icons.close_rounded),
                          )
                        : null,
                  ),
                ),
              ],
            ),
          ),
          if (_searchQuery.isEmpty) ...[
            SizedBox(
              height: 198,
              child: PageView.builder(
                controller: _heroController,
                itemCount: featured.length,
                onPageChanged: (index) => setState(() => _heroPage = index),
                itemBuilder: (context, index) {
                  final item = featured[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.sm),
                    child: GestureDetector(
                      onTap: () => _openProductDetail(item),
                      child: WeaveArtworkBox(
                        structure: item.weaveStructure,
                        palette: item.palette,
                        height: 198,
                        density: 13,
                        borderRadius: AppRadii.lg,
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CraftStatPill(
                                    icon: Icons.auto_awesome,
                                    label: 'Featured Loom',
                                    backgroundColor:
                                        AppColors.saffronGold.withAlpha(230),
                                    foregroundColor: AppColors.loomCharcoal,
                                  ),
                                  CraftStatPill(
                                    icon: Icons.schedule,
                                    label: '${item.loomHours}h craft',
                                    backgroundColor: Colors.black.withAlpha(140),
                                    foregroundColor: Colors.white,
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    style: textTheme.titleLarge?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${item.originRegion} • ${AppFormatters.formatInr(item.priceInr)}',
                                    style: textTheme.bodySmall?.copyWith(
                                      color: Colors.white.withAlpha(230),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                featured.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  height: 6,
                  width: _heroPage == index ? 22 : 6,
                  decoration: BoxDecoration(
                    color: _heroPage == index
                        ? colorScheme.primary
                        : colorScheme.outline,
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              itemCount: AppConstants.craftCategories.length,
              separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
              itemBuilder: (context, index) {
                final category = AppConstants.craftCategories[index];
                final isSelected = widget.selectedCategory == category;
                return ChoiceChip(
                  label: Text(category),
                  selected: isSelected,
                  onSelected: (_) => widget.onCategoryChanged(category),
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: SectionHeader(
              title: widget.selectedCategory == 'All Crafts'
                  ? 'Handwoven Creations'
                  : widget.selectedCategory,
              subtitle: '${filtered.length} artisan pieces available',
              actionLabel: 'Open Studio',
              onActionTap: widget.onOpenStudio,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          if (filtered.isEmpty)
            Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                children: [
                  Icon(
                    Icons.search_off_rounded,
                    size: 44,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'No matching weaves found',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Try clearing your search or selecting All Crafts.',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Column(
                children: filtered
                    .map(
                      (product) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: _TextileProductCard(
                          product: product,
                          isSaved: widget.savedProductIds.contains(product.id),
                          onToggleSaved: () => widget.onToggleSaved(product.id),
                          onTap: () => _openProductDetail(product),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
        ],
      ),
    );
  }
}

class _TextileProductCard extends StatelessWidget {
  const _TextileProductCard({
    required this.product,
    required this.isSaved,
    required this.onToggleSaved,
    required this.onTap,
  });

  final TextileProduct product;
  final bool isSaved;
  final VoidCallback onToggleSaved;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WeaveArtworkBox(
              structure: product.weaveStructure,
              palette: product.palette,
              height: 132,
              density: 12,
              borderRadius: 0,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CraftStatPill(
                      icon: Icons.grid_on,
                      label: product.weaveStructure,
                      backgroundColor: Colors.black.withAlpha(145),
                      foregroundColor: Colors.white,
                    ),
                    Material(
                      color: Colors.black.withAlpha(135),
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: onToggleSaved,
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Icon(
                            isSaved ? Icons.favorite : Icons.favorite_border,
                            size: 18,
                            color: isSaved
                                ? AppColors.saffronGold
                                : Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          product.title,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        AppFormatters.formatInr(product.priceInr),
                        style: textTheme.titleMedium?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.subtitle,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${product.artisanName} • ${product.originRegion}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.labelMedium?.copyWith(
                            color: colorScheme.secondary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      ...product.palette.map(
                        (c) => Container(
                          width: 12,
                          height: 12,
                          margin: const EdgeInsets.only(left: 4),
                          decoration: BoxDecoration(
                            color: c,
                            shape: BoxShape.circle,
                            border: Border.all(color: colorScheme.outline),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
