import 'package:flutter/material.dart';

class SearchWithFilter extends StatelessWidget {
  final TextEditingController? controller;
  final String hint;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onSubmitted;
  final VoidCallback? onFilterTap;

  const SearchWithFilter({
    super.key,
    this.controller,
    this.hint = 'Паста карбонара',
    this.onChanged,
    this.onSubmitted,
    this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: c.outlineVariant, width: 1),
      ),
      child: Row(
        children: [
          const SizedBox(width: 14),
          Icon(Icons.search, size: 20, color: c.onSurface.withOpacity(.6)),
          const SizedBox(width: 8),

          // Поле ввода без собственных бордеров
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              onSubmitted: (_) => onSubmitted?.call(),
              decoration: InputDecoration(
                hintText: hint,
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),

          // Тонкий разделитель
          Container(
            width: 1,
            height: 28,
            color: c.outlineVariant,
          ),
          const SizedBox(width: 8),

          // Кнопка фильтра (круглая, внутри общей капсулы)
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: Material(
              color: c.primaryContainer,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onFilterTap,
                child: const SizedBox(
                  width: 36,
                  height: 36,
                  child: Icon(Icons.tune, size: 20),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
