import 'package:flutter/material.dart';
import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:settings_page_design_73azn/controller/helper.dart';
import 'package:settings_page_design_73azn/screens/home%20screen/home_screen.dart';
import 'package:settings_page_design_73azn/themes/app_themes.dart';
import 'package:easy_localization/easy_localization.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await Helper.init();

  runApp(
    EasyLocalization(
      supportedLocales: [Locale('ar'), Locale('en')],
      path: 'assets/lang',
      child: MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  final Map<String, ThemeData> theme = {
    'dark': ThemeData.dark(),
    'light': ThemeData.light(),
  };
  MainApp({super.key});
  @override
  Widget build(BuildContext context) {
    ThemeData curTheme = theme[Helper.loadTheme()] ?? ThemeData.dark();
    return ThemeProvider(
      initTheme: curTheme,
      builder: (_, theme) {
        return MaterialApp(
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          home: HomeScreen(),
        );
      },
    );
  }
}
