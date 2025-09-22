import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/services/purpose_catalog.dart';
import '../../domain/repositories/recipe_repository.dart';
import '../bloc/recipe_bloc.dart';
import '../bloc/recipe_event.dart';
import '../pages/purpose_results_page.dart';

class PurposeCards extends StatefulWidget {
  const PurposeCards({super.key});

  @override
  State<PurposeCards> createState() => _PurposeCardsState();
}

class _PurposeCardsState extends State<PurposeCards> {
  int? breakfastId, lunchId, dinnerId;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadIds();
  }

  Future<void> _loadIds() async {
    final catalog = GetIt.I<PurposeCatalog>();
    await catalog.ensureLoaded();
    // find ids by names like `На завтрак`, `На обед`, `На ужин`
    int? findIdByContains(String needle) {
      final lower = needle.toLowerCase();
      for (final entry in catalog.nameByIdMap.entries) {
        final name = entry.value.toLowerCase().trim();
        if (name.contains(lower)) return entry.key;
      }
      return null;
    }
    setState(() {
      breakfastId = findIdByContains('на завтрак');
      lunchId     = findIdByContains('на обед');
      dinnerId    = findIdByContains('на ужин');
      loading = false;
    });
  }

  String uiTitle(String name) {
    final s = name.toLowerCase().replaceFirst(RegExp(r'^на\s+'), '');
    return s.isEmpty ? 'Рецепты' : (s[0].toUpperCase() + s.substring(1));
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const SizedBox(height: 110, child: Center(child: CircularProgressIndicator(strokeWidth: 2)));
    }
    final cards = <_CardCfg>[
      _CardCfg('Завтрак', Icons.free_breakfast, purposeId: breakfastId),
      _CardCfg('Обед', Icons.ramen_dining, purposeId: lunchId),
      _CardCfg('Ужин', Icons.nightlight_round, purposeId: dinnerId),
    ];

    return SizedBox(
  height: 110,
  child: Center(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Wrap(
        spacing: 12,                 // расстояние между карточками
        runSpacing: 12,              // (на будущее, если карточек станет больше и они перенесутся)
        alignment: WrapAlignment.center,     // <-- по центру
        runAlignment: WrapAlignment.center,  // <-- по центру по «рядам»
        children: cards.map((cfg) {
          final c = Theme.of(context).colorScheme;
          return _PurposeCard(
            title: cfg.title,
            icon: cfg.icon,
            color: c.primaryContainer,
            disabled: cfg.purposeId == null,
            onTap: () async {
              if (cfg.purposeId != null) {
                final catalog = GetIt.I<PurposeCatalog>();
                await catalog.ensureLoaded();
                final name = catalog.nameById(cfg.purposeId!) ?? cfg.title;
                final title = uiTitle(name);
                if (!context.mounted) return;
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => BlocProvider(
                    create: (_) => RecipeBloc(GetIt.I<RecipeRepository>())
                      ..add(LoadRecipes(purpose: cfg.purposeId)),
                    child: PurposeResultsPage(title: title),
                  ),
                ));
              }
            },
          );
        }).toList(),
      ),
    ),
  ),
);
  }
}

class _CardCfg {
  final String title;
  final IconData icon;
  final int? purposeId;
  _CardCfg(this.title, this.icon, {this.purposeId,});
}

class _PurposeCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final bool disabled;

  const _PurposeCard({required this.title, required this.icon, required this.color, required this.onTap, this.disabled=false,});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: disabled ? 0.4 : 1,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: disabled ? null : onTap,
        child: Container(
          width: 96,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [BoxShadow(blurRadius: 6, offset: Offset(0,2), color: Colors.black12)],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: Colors.white,
                child: Icon(icon, size: 22),
              ),
              const SizedBox(height: 8),
              Text(title, textAlign: TextAlign.center, maxLines: 2,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
