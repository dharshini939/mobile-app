import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/validators.dart';
import '../../data/models/weave_pattern.dart';
import '../../data/repositories/mock_weavora_repository.dart';
import '../../shared/widgets/craft_stat_pill.dart';
import '../../shared/widgets/section_header.dart';
import '../../shared/widgets/weave_pattern_painter.dart';

/// Interactive Weave Studio allowing live loom structure, thread density,
/// and natural dye palette customization.
class WeaveStudioScreen extends StatefulWidget {
  const WeaveStudioScreen({
    super.key,
    required this.savedBlueprintsCount,
    required this.onSaveBlueprint,
    required this.onOpenMenu,
    required this.onOpenQuickMenu,
  });

  final int savedBlueprintsCount;
  final ValueChanged<WeavePattern> onSaveBlueprint;
  final VoidCallback onOpenMenu;
  final VoidCallback onOpenQuickMenu;

  @override
  State<WeaveStudioScreen> createState() => _WeaveStudioScreenState();
}

class _WeaveStudioScreenState extends State<WeaveStudioScreen> {
  final MockWeavoraRepository _repository = const MockWeavoraRepository();

  late String _selectedStructure;
  late List<Color> _selectedPalette;
  double _warpDensity = 14;
  int _selectedPresetIndex = 0;

  @override
  void initState() {
    super.initState();
    final initial = _repository.getPatterns().first;
    _selectedStructure = initial.structure;
    _selectedPalette = initial.palette;
    _warpDensity = (initial.warpCount / 10).clamp(8, 24).toDouble();
  }

  void _applyPreset(int index, WeavePattern pattern) {
    setState(() {
      _selectedPresetIndex = index;
      _selectedStructure = pattern.structure;
      _selectedPalette = pattern.palette;
      _warpDensity = (pattern.warpCount / 10).clamp(8, 24).toDouble();
    });
  }

  Future<void> _openSaveBlueprintDialog(int warpThreads, int weftThreads) async {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController(
      text: '$_selectedStructure Draft',
    );

    final savedName = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Save Weave Blueprint'),
        content: Form(
          key: formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: TextFormField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Blueprint Name',
              hintText: 'e.g. Indigo Heritage Twill',
            ),
            validator: (value) => AppValidators.validateRequiredText(
              value,
              'Blueprint name',
              minLength: 3,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState?.validate() ?? false) {
                Navigator.of(dialogContext).pop(nameController.text.trim());
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    nameController.dispose();
    if (savedName == null || !mounted) return;

    final blueprint = WeavePattern(
      id: 'custom-${DateTime.now().millisecondsSinceEpoch}',
      name: savedName,
      structure: _selectedStructure,
      description: 'Custom studio draft',
      warpCount: warpThreads,
      weftCount: weftThreads,
      palette: _selectedPalette,
    );
    widget.onSaveBlueprint(blueprint);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Saved "$savedName" blueprint to Studio.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final patterns = _repository.getPatterns();
    final palettes = _repository.getStudioPalettes();
    final warpThreads = (_warpDensity * 10).round();
    final weftThreads = (warpThreads * 0.85).round();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Navigation Menu',
          onPressed: widget.onOpenMenu,
          icon: const Icon(Icons.menu_rounded),
        ),
        title: const Text('Weave Studio'),
        actions: [
          CraftStatPill(
            icon: Icons.layers_outlined,
            label: '${widget.savedBlueprintsCount} Saved',
            backgroundColor: colorScheme.primaryContainer,
            foregroundColor: colorScheme.onPrimaryContainer,
          ),
          IconButton(
            tooltip: 'Quick Navigation',
            onPressed: widget.onOpenQuickMenu,
            icon: const Icon(Icons.apps_rounded),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WeaveArtworkBox(
                  structure: _selectedStructure,
                  palette: _selectedPalette,
                  height: 210,
                  density: _warpDensity.round(),
                  borderRadius: 0,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CraftStatPill(
                          icon: Icons.grid_4x4,
                          label: _selectedStructure,
                          backgroundColor: Colors.black.withAlpha(145),
                          foregroundColor: Colors.white,
                        ),
                        CraftStatPill(
                          icon: Icons.straighten,
                          label: 'Warp $warpThreads EPI • Weft $weftThreads PPI',
                          backgroundColor: Colors.black.withAlpha(145),
                          foregroundColor: Colors.white,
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
                      Text(
                        'Structure',
                        style: textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Wrap(
                        spacing: AppSpacing.xs,
                        runSpacing: AppSpacing.xs,
                        children: AppConstants.weaveStructures
                            .map(
                              (structure) => ChoiceChip(
                                label: Text(structure),
                                selected: _selectedStructure == structure,
                                onSelected: (_) => setState(
                                  () => _selectedStructure = structure,
                                ),
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Thread Density',
                            style: textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            '$warpThreads threads/in',
                            style: textTheme.labelMedium?.copyWith(
                              color: colorScheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      Slider(
                        value: _warpDensity,
                        min: 8,
                        max: 24,
                        divisions: 16,
                        onChanged: (value) =>
                            setState(() => _warpDensity = value),
                      ),
                      Text(
                        'Natural Dye Palette',
                        style: textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        children: [
                          ...palettes.map((palette) {
                            final isSelected = _selectedPalette == palette;
                            return GestureDetector(
                              onTap: () =>
                                  setState(() => _selectedPalette = palette),
                              child: Container(
                                margin:
                                    const EdgeInsets.only(right: AppSpacing.sm),
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.circular(AppRadii.pill),
                                  border: Border.all(
                                    color: isSelected
                                        ? colorScheme.primary
                                        : colorScheme.outlineVariant,
                                    width: isSelected ? 2 : 1,
                                  ),
                                ),
                                child: Row(
                                  children: palette
                                      .map(
                                        (color) => Container(
                                          width: 14,
                                          height: 14,
                                          margin: const EdgeInsets.symmetric(
                                            horizontal: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: color,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                      )
                                      .toList(),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: () =>
                              _openSaveBlueprintDialog(warpThreads, weftThreads),
                          icon: const Icon(Icons.bookmark_add_outlined),
                          label: const Text('Save Weave Blueprint'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(
            title: 'Heritage Loom Presets',
            subtitle: 'Tap any motif to load onto the loom canvas',
          ),
          const SizedBox(height: AppSpacing.md),
          ...List.generate(patterns.length, (index) {
            final pattern = patterns[index];
            final isActive = _selectedPresetIndex == index;
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadii.md),
                  side: BorderSide(
                    color: isActive
                        ? colorScheme.primary
                        : colorScheme.outlineVariant,
                    width: isActive ? 1.5 : 1,
                  ),
                ),
                child: ListTile(
                  onTap: () => _applyPreset(index, pattern),
                  leading: SizedBox(
                    width: 48,
                    height: 48,
                    child: WeaveArtworkBox(
                      structure: pattern.structure,
                      palette: pattern.palette,
                      height: 48,
                      density: 8,
                      borderRadius: 10,
                    ),
                  ),
                  title: Text(
                    pattern.name,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    '${pattern.structure} • ${pattern.description}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Icon(
                    isActive ? Icons.check_circle : Icons.play_circle_outline,
                    color: isActive
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
