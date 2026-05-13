import 'package:flutter/material.dart';

class TitleWidget extends StatelessWidget {
  const TitleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      "Bienvenido a H2O VITAL",
      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
    );
  }
}
