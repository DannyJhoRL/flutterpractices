import 'package:flutter/material.dart';
import 'home_page.dart';
import 'form_page.dart';
import 'summary_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      //Ruta inicial
      initialRoute: '/',

      //Rutas renombradas
      routes: {
        '/': (context) => const HomePage(),
        '/form': (context) => const FormPage(),
        '/summary': (context) => const SummaryPage(),
      },
    );
  }
}
