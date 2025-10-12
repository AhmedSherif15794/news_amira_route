import 'package:flutter/material.dart';
import 'package:news_amira_route/caching/shared_prefs.dart';

class AppThemeProvider extends ChangeNotifier {
  bool isDarkMode = SharedPrefs.getData("dark_mode") ?? false;

  ThemeMode themeMode = ThemeMode.light;

  // ThemeMode getThemeMode() {
  //   if (isDarkMode) {
  //     themeMode = ThemeMode.dark;
  //   } else {
  //     themeMode = ThemeMode.light;
  //   }
  //   return themeMode;
  // }

  // change theme
  void changeTheme(ThemeMode theme) {
    if (themeMode == theme) return;
    themeMode = theme;
    if (themeMode == ThemeMode.dark) {
      SharedPrefs.setData("dark_mode", true);
    } else {
      SharedPrefs.setData("dark_mode", false);
    }
    notifyListeners();
  }

  // is dark mode?
  bool isDark() {
    if (themeMode == ThemeMode.dark) {
      return true;
    }
    return false;
  }
}
