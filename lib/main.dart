import 'package:app_1_flutter/pages/calculator.page.dart';
import 'package:app_1_flutter/pages/home.page.dart';
import 'package:app_1_flutter/pages/home1.page.dart';
import 'package:app_1_flutter/pages/media.page.dart';
import 'package:app_1_flutter/pages/widgets.page.dart';
import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App 1',
      home: SecondHomeScreen(res: '',),
      initialRoute: "/home1",
      routes: {
        "/home": (context) => HomeScreen(),
        "/calculator": (context) => Calculator(),
        "/media": (context) => Media(),
        "/widgets": (context) => Widgets(),
      },
    );
  }
}


