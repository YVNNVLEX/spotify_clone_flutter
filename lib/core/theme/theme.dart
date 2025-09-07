import 'package:flutter/material.dart';
import 'package:spotify_clone/core/theme/app_pallette.dart';

class AppTheme{
  static final darkThemeMode = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: Pallete.backgroundColor,
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: EdgeInsets.all(27),
      enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Pallete.borderColor,
            width: 3.0,
          ),
          borderRadius: BorderRadius.circular(10)
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Pallete.gradient2,
            width: 3.0,
          ),
          borderRadius: BorderRadius.circular(10)
      )
    )
  ); 
}