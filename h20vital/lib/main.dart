import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'flutter1/widgets/home.dart';
import 'flutter2/screens/basic_form.dart';
import 'flutter2/screens/calculadora.dart';
import 'flutter2/screens/login.dart';
import 'flutter2/screens/dashboard.dart';
import 'flutter2/screens/perfil.dart';
import 'flutter2/screens/historial.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'H2O VITAL',
      theme: ThemeData(
        colorScheme: ColorScheme.dark(),
      ),
      home: const Home(),
      routes: {
        '/form': (context) => const BasicForm(),
        '/calculadora': (context) => const Calculadora(),
        '/login': (context) => const Login(),
        '/dashboard': (context) => const Dashboard(),
        '/perfil': (context) => const Perfil(),
        '/historial': (context) => const Historial(),
      },
    );
  }
}
