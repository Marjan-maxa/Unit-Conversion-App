import 'package:flutter/material.dart';
import 'package:unitconversion/core/app_strings.dart';
import 'package:unitconversion/presentation/providers/converter_provider.dart';
import 'package:provider/provider.dart';
class TextfieldForm extends StatefulWidget {
  const TextfieldForm({super.key});

  @override
  State<TextfieldForm> createState() => _TextfieldFormState();
}

class _TextfieldFormState extends State<TextfieldForm> {
  late TextEditingController _controller;
  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: context.read<ConverterProvider>().inputText,
    );
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: AppStrings.inputLabel,
        hintText: 'e.g. 100',
        prefixIcon: Icon(Icons.edit_note),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onChanged: (value) {
        context.read<ConverterProvider>().updateInput(value);
      },
    );
  }
}
