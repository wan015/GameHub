import 'package:flutter/material.dart';

class CategoryFilter extends StatelessWidget {
  const CategoryFilter({
    super.key,
    required this.genres,
    required this.selected,
    required this.onSelected,
  });

  final List<String> genres;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: genres.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final genre = genres[index];
          final active = genre == selected;
          return ChoiceChip(
            label: Text(genre),
            selected: active,
            onSelected: (_) => onSelected(genre),
            showCheckmark: false,
            backgroundColor: const Color(0xFF171B2B),
            selectedColor: const Color(0xFF8055E8),
            side: BorderSide(color: active ? const Color(0xFF8055E8) : const Color(0xFF292E42)),
            labelStyle: TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            ),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
          );
        },
      ),
    );
  }
}
