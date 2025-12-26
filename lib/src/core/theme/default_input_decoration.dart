import 'package:flutter/material.dart';

class DefaultInputDecoration {
  // Configuração global de TextFields
  static final decoration = InputDecorationTheme(
    filled: true,
    fillColor: Colors.grey[200],
    contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),

    // Bordas para diferentes estados
    border: OutlineInputBorder(
      borderRadius: _kDefaultBorderRadius,
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: _kDefaultBorderRadius,
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: _kDefaultBorderRadius,
      borderSide: const BorderSide(color: Colors.blue, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: _kDefaultBorderRadius,
      borderSide: const BorderSide(color: Colors.red),
    ),

    // Estilos de texto internos
    labelStyle: const TextStyle(color: Colors.grey),
    floatingLabelStyle: const TextStyle(color: Colors.blue),
  );
}

BorderRadius _kDefaultBorderRadius = BorderRadius.circular(
  _kDefaultCircularBorder,
);

double _kDefaultCircularBorder = 12;
