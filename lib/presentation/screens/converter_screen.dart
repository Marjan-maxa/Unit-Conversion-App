import 'package:flutter/material.dart';
import 'package:unitconversion/core/app_colors.dart';
import 'package:unitconversion/core/app_strings.dart';
import 'package:provider/provider.dart';
import 'package:unitconversion/presentation/providers/converter_provider.dart';
import 'package:unitconversion/presentation/widgets/categoty_selector.dart';
import 'package:unitconversion/presentation/widgets/result_card.dart';
import 'package:unitconversion/presentation/widgets/textfield.dart';
import 'package:unitconversion/presentation/widgets/unit_dropdown.dart';

class ConverterScreen extends StatelessWidget {
  const ConverterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ConverterProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.seedColor.withAlpha(110),
        centerTitle: true,
        title: const Text(AppStrings.appTitle),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
            spacing: 20,
            children: [
              const SizedBox(height: 10,),
              Text(AppStrings.chooseCategory),
              CategotySelector(),
              const SizedBox(height: 10,),
              Text(AppStrings.enterValue),
              TextfieldForm(),
              const SizedBox(height: 10,),
              Text(AppStrings.selectUnits),
              Row(
                children: [
                  Expanded(
                    child: UnitDropdown(
                      label: AppStrings.fromLabel,
                      selectedUnits: provider.fromUnit,
                      units: provider.currentUnit,
                      onChanged: (value) => context
                          .read<ConverterProvider>()
                          .updateFromUnit(value!),
                    ),
                  ),
                  IconButton(
                    onPressed: () => context.read<ConverterProvider>().swap(),
                    icon: Icon(Icons.swap_horiz),
                  ),
                  Expanded(
                    child: UnitDropdown(
                      label: AppStrings.toLabel,
                      selectedUnits: provider.toUnit,
                      units: provider.currentUnit,
                      onChanged: (value) => context
                          .read<ConverterProvider>()
                          .updateToUnit(value!),
                    ),
                  ),


                ],
              ),
              const SizedBox(height: 10,),
              ResultCard()
            ],
          ),
        ),
      ),
    );
  }
}

// 1:09
