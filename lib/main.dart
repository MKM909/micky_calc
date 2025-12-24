import 'package:flutter/material.dart';
import 'package:micky_calc/screens/calc_screen.dart';
import 'package:micky_calc/screens/splash_screen.dart';
import 'package:micky_calc/utlils/theme_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: ThemeManager.instance, // 👀 listen to theme changes
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Frosted Calculator',
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: ThemeManager.instance.isDarkMode
              ? ThemeMode.dark
              : ThemeMode.light,
          home: SplashScreen(), // 🔥 entire home rebuilt on toggle
        );
      },
    );
  }
}