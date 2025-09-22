import 'package:flutter/material.dart';
import '../../../recipes/domain/entities/recipe.dart';

class RecentThumbCard extends StatelessWidget {
  final Recipe recipe;
  final VoidCallback onTap;
  const RecentThumbCard({super.key, required this.recipe, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: AspectRatio(
          aspectRatio: 4/3, // как в макете
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(recipe.imageUrl ?? '', fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: Colors.black12)),
            ],
          ),
        ),
      ),
    );
  }
}
