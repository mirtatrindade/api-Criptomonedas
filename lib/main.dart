import 'package:api_criptomonedas/pag1.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Pag1(),
      debugShowCheckedModeBanner: false,
    );
  }
}
