import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:semana_3_practica/counter_provider.dart';
import 'package:semana_3_practica/counter_page.dart';

void main() {
  // runApp(const MyApp());
  runApp(
    ChangeNotifierProvider(
      create: (_) => CounterProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo SetState',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: CounterPage(),
    );
  }
}
