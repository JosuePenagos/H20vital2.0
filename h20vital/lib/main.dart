import 'package:flutter/material.dart';
import 'flutter1/widgets/home.dart';
import 'flutter2/screens/basic_form.dart';
import 'flutter2/screens/calculadora.dart';
import 'flutter2/screens/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        // useMaterial3: false,
        colorScheme: ColorScheme.dark(),
      ),
      // Pantalla inicial
      home: const Home(),

      // Rutas para navegar
      routes: {
        '/form': (context) => const BasicForm(),
        '/calculadora': (context) => const Calculadora(),
        '/login': (context) => const Login(),
      },
    );
  }
}
