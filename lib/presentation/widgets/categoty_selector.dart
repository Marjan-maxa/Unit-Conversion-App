import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unitconversion/core/app_colors.dart';
import 'package:unitconversion/presentation/providers/converter_provider.dart';

class CategotySelector extends StatefulWidget {
  const CategotySelector({super.key});

  @override
  State<CategotySelector> createState() => _CategotySelectorState();
}

class _CategotySelectorState extends State<CategotySelector> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ConverterProvider>();
    return Row(
      spacing: 8,
         mainAxisAlignment: .spaceEvenly,
      children: List.generate(provider.categories.length, (index) {
        final category = provider.categories[index];
        final isSelected = provider.selectedIndex == index;
        return GestureDetector(
          onTap: ()=>context.read<ConverterProvider>().selectedCategory(index),
          child: Container(
            height: 85,
            width: 115,

            decoration: BoxDecoration(
              color: isSelected ? AppColors.seedColor.withAlpha(110) : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(15),
            ),
              child: Column(
                mainAxisAlignment: .center,
                  children: [
                Icon(category.iconData),
                    Text(category.name)

          ]
              )
          ),
        );
      }),
    );
  }
}
