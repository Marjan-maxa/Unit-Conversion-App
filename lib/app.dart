import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unitconversion/presentation/providers/converter_provider.dart';
import 'package:unitconversion/presentation/screens/converter_screen.dart';



class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ConverterProvider(),
      child: MaterialApp(
         home: ConverterScreen(),
      ),
    );
  }
}
