import 'package:flutter/material.dart';

class AppTheme 
{
  ThemeData getTheme() => ThemeData(
        useMaterial3: true,
        //colorSchemeSeed: Colors.red,
        colorScheme:ColorScheme.fromSeed(
          seedColor: Colors.red,
          primary: Colors.red,
          secondary: Colors.white,
          ),
          scaffoldBackgroundColor: Colors.red,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            titleTextStyle: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
      );
}