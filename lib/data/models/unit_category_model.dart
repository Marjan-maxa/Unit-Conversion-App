import 'package:flutter/material.dart';

import '../../domain/entities/unit_category.dart';

class UnitCategoryModel extends unitCategoty{
  UnitCategoryModel({
    required super.name,
    required super.iconData,
    required super.units,
});
  static List<UnitCategoryModel> categories = [
    UnitCategoryModel(
      name: 'Length',
      iconData: Icons.straighten,
      units: ['Meter', 'Kilometer', 'Mile', 'Foot', 'Inch', 'Centimeter'],
    ),
    UnitCategoryModel(
      name: 'Weight',
      iconData: Icons.fitness_center,
      units: ['Kilogram', 'Gram', 'Pound', 'Ounce'],
    ),
    UnitCategoryModel(
      name: 'Temperature',
      iconData: Icons.thermostat,
      units: ['Celsius', 'Fahrenheit', 'Kelvin'],
    ),

  ];
  static double convert({
    required double value,
    required String fromUnit,
    required String toUnit,
    required String categoryName,
  }){
    if (fromUnit == toUnit) return value;
    switch(categoryName){
      case 'Length':

      case 'Weight':

      case 'Temperature':
    }
  }
  static double _convertLength(double value, String fromUnit, String toUnit){
    if (fromUnit == toUnit) return value;
final double intMeters=;
  }
  static double _toMeter(double value, String unit) {
    switch (unit) {
      case 'Meter':
        return value;
      case 'Kilometer':
        return value * 1000;
      case 'Mile':
        return value * 1609.34;
      case 'Foot':
        return value * 0.3048;
      case 'Inch':
        return value * 0.0254;
      case 'Centimeter':
        return value * 0.01;
      default:
        return value;
    }
  }

  static double _fromMeter(double value, String unit) {
    switch (unit) {
      case 'Meter':
        return value;
      case 'Kilometer':
        return value / 1000;
      case 'Mile':
        return value / 1609.34;
      case 'Foot':
        return value / 0.3048;
      case 'Inch':
        return value / 0.0254;
      case 'Centimeter':
        return value / 0.01;
      default:
        return value;
    }
  }


}