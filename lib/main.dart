import 'package:flutter/material.dart';

void main() {
  runApp(const YuyayApp());
}

class YuyayApp extends StatelessWidget {
  const YuyayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yuyay',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A5276)),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('Yuyay')),
        body: const Center(child: Text('Base inicial de la aplicación')),
      ),
    );
  }
}
