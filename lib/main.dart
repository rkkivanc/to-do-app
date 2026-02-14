import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_app/Pages/home_page.dart';
void main() async {

  await Hive.initFlutter();

  await Hive.openBox("toDoBox");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'To Do App',
      theme: ThemeData(
        //scaffoldBackgroundColor: Colors.cyan[200],
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: Colors.cyan,
          secondary: Colors.cyanAccent,
        ),
        appBarTheme: const AppBarTheme(
            backgroundColor: Colors.cyanAccent,
          ),
      ),
      home: HomePage(),
    );
  }
}

