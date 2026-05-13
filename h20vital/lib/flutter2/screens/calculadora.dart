import 'package:flutter/material.dart';

class Calculadora extends StatefulWidget {
  const Calculadora({super.key});

  @override
  State<Calculadora> createState() => _CalculadoraState();
}

class _CalculadoraState extends State<Calculadora> {
  final pesoController = TextEditingController();

  String resultado = "";

  void calcularAgua() {
    double? peso = double.tryParse(pesoController.text);

    if (peso == null) {
      setState(() {
        resultado = "Ingrese un peso válido";
      });

      return;
    }

    // 35 ml por kilogramo
    double aguaMl = peso * 35;

    // vaso promedio 250 ml
    double vasos = aguaMl / 250;

    setState(() {
      resultado =
          "Debes tomar aproximadamente ${vasos.toStringAsFixed(1)} vasos de agua al día.";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff2508a9),
      appBar: AppBar(
        title: const Text("Calculadora H2O VITAL"),
        backgroundColor: const Color(0xff0e22db),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Calcula tu hidratación diaria",
              style: TextStyle(
                color: Color(0xff06c523),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            TextField(
              controller: pesoController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Ingrese su peso en KG",
                filled: true,
                fillColor: Color(0xff7ea4c6),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyan,
                foregroundColor: Color(0xffd4a6a6),
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
              ),
              onPressed: calcularAgua,
              child: const Text(
                "CALCULAR",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              resultado,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
