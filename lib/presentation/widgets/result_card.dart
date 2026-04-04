import 'package:flutter/material.dart';
import 'package:unitconversion/core/app_colors.dart';
import 'package:unitconversion/core/app_strings.dart';
import 'package:unitconversion/presentation/providers/converter_provider.dart';
import 'package:provider/provider.dart';
class ResultCard extends StatelessWidget {
  const ResultCard({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ConverterProvider>();
    return Container(
      padding: .all(16),
      height: 190,
      width: 400,
      decoration: BoxDecoration(
        color: AppColors.seedColor.withAlpha(110),
        borderRadius: BorderRadius.circular(15),
        

      ),
      child: Column(
        mainAxisAlignment: .center,
        crossAxisAlignment: .center,
        children: [
          Text(AppStrings.resultLabel,style: TextStyle(fontWeight: .bold)),
          const SizedBox(height: 20,),
          Text(provider.result,style: TextTheme.of(context).displaySmall?.copyWith(
            color: Colors.black.withAlpha(120),fontSize: 35,fontWeight: .bold
          ),),
          const SizedBox(height: 20,),
          Text('${provider.fromUnit}->${provider.toUnit},',style: TextStyle(fontWeight: .bold),)
        ],
      ),
    );
  }
}
