import 'package:flutter/material.dart';

const colorList = <Color>[
  Colors.blue,
  Colors.green,
  Colors.red,
  Colors.purple,
  Colors.pink,
  Colors.orange,
];

class AppTheme {
  final int selectedColor;
  final bool isDarkmode;

  AppTheme( {
    this.isDarkmode=false,
    this.selectedColor=0
    }): assert(selectedColor >= 0, 'selected color must be greater than 0');

    ThemeData getTheme()=>ThemeData(
      useMaterial3: true,
      brightness: isDarkmode ? Brightness.dark : Brightness.light,
      colorSchemeSeed: colorList[selectedColor]
    );

    AppTheme copyWith({ 
      int? selectedColor,
      bool? isDarkmode
    })=>AppTheme(
      selectedColor: selectedColor ?? this.selectedColor,
      isDarkmode: isDarkmode ?? this.isDarkmode
    );
}