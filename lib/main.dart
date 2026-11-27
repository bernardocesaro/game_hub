import 'package:flutter/material.dart';
import 'package:game_hub/controllerBinding.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:game_hub/screens/game_list_page.dart';

void main() {
  ControllerBinding().dependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Projeto Mobile - Game Hub',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const GameListPage(title: 'Game Hub - Página Inicial'),
    );
  }
}
