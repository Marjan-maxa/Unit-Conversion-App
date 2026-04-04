import 'package:flutter/cupertino.dart';
import 'package:unitconversion/core/app_strings.dart';
import 'package:unitconversion/data/models/unit_category_model.dart';
import 'package:unitconversion/domain/entities/unit_category.dart';

class ConverterProvider extends ChangeNotifier {
  List<unitCategoty> _cetegory = UnitCategoryModel.categories;
  int _selectedIndex = 0;
  String _inputText = '';
  String _fromUnit = '';
  String _toUnit = '';

  List<unitCategoty> get categories => _cetegory;
  int get selectedIndex => _selectedIndex;
  String get inputText => _inputText;
  String get fromUnit => _fromUnit;
  String get toUnit => _toUnit;
  List<String> get _currentUnit => _cetegory[_selectedIndex].units;
  List<String> get currentUnit => _currentUnit;
  ConverterProvider() {
    _fromUnit = _currentUnit[0];
    _toUnit = _currentUnit[1];
  }
  String get result {
    final double? inputValue = double.tryParse(_inputText);
    if (inputValue == null) return AppStrings.resultHint;
    final double converted = UnitCategoryModel.convert(
      value: inputValue,
      fromUnit: fromUnit,
      toUnit: toUnit,
      categoryName: _cetegory[_selectedIndex].name,
    );
    return _format(converted);
  }

  String _format(double value) {
    String str = value.toStringAsFixed(6);
    str = str.replaceAll(RegExp(r'0+$'), '');
    str = str.replaceAll(RegExp(r'\.$'), '');
    return str;
  }

  void selectedCategory(int index){
    _selectedIndex = index;
    _fromUnit = _currentUnit[0];
    _toUnit = _currentUnit[1];
    _inputText='';
    notifyListeners();
  }
  void updateInput(String value) {
    _inputText = value;
    notifyListeners();
  }
  void updateFromUnit(String unit){
    _fromUnit = unit;
    notifyListeners();

  }
  void updateToUnit(String unit){
    _toUnit = unit;
    notifyListeners();

  }
  void swap(){
    final  temp = _fromUnit;
    _fromUnit = _toUnit;
    _toUnit = temp;
    notifyListeners();
  }
}
//1:33 second after again