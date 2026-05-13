import 'package:flutter/material.dart';

class DescriptionWidget extends StatelessWidget {
  const DescriptionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(10),
      child: Text(
        "Tu salud comienza con una buena hidratación.\n"
        "Calcula fácilmente tu consumo ideal de agua diaria según tu peso corporal.",
        textAlign: TextAlign.center,
      ),
    );
  }
}
