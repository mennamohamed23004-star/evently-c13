import 'package:evently_c13/core/AppStyle.dart';
import 'package:evently_c13/core/color_manager.dart';
import 'package:evently_c13/ui/start_screen/screen/start_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: AppStyle.lightTheme,
      darkTheme: AppStyle.darkTheme,
      themeMode: ThemeMode.dark,
      routes: {
        StartScreen.routeName:(_)=>StartScreen()
      },
      initialRoute: StartScreen.routeName,

    ); }
}

