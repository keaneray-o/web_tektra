import 'package:flutter/material.dart';
import 'package:web_tektra/pages/Dashboard_utama.dart';

void main() {
  runApp(const TektraApp());
}

class TektraApp extends StatelessWidget {
  const TektraApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const TektraDashboard(),
    );
  }
}


