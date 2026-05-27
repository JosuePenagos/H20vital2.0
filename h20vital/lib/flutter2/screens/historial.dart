import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Historial extends StatefulWidget {
  const Historial({super.key});

  @override
  State<Historial> createState() => _HistorialState();
}

class _HistorialState extends State<Historial> {
  List<Map<String, dynamic>> _registros = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargarHistorial();
  }

  Future<void> _cargarHistorial() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final snapshot = await FirebaseFirestore.instance
        .collection('usuarios')
        .doc(user.uid)
        .collection('historial')
        .orderBy('fecha', descending: true)
        .limit(30)
        .get();

    setState(() {
      _registros = snapshot.docs.map((doc) => doc.data()).toList();
      _cargando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0a1628),
      appBar: AppBar(
        title: const Text("Historial de Hidratación"),
        backgroundColor: const Color(0xff0e22db),
      ),
      body: _cargando
          ? const Center(child: CircularProgressIndicator(color: Colors.cyan))
          : _registros.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.water_drop_outlined,
                          color: Colors.white24, size: 80),
                      SizedBox(height: 16),
                      Text(
                        "Aún no hay registros",
                        style: TextStyle(color: Colors.white54, fontSize: 18),
                      ),
                      Text(
                        "¡Empieza a registrar tu agua hoy!",
                        style: TextStyle(color: Colors.white38, fontSize: 14),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _registros.length,
                  itemBuilder: (context, index) {
                    final registro = _registros[index];
                    final vasos = registro['vasos'] ?? 0;
                    final fecha = registro['fecha'] ?? '';
                    final meta = 8;
                    final cumplioMeta = vasos >= meta;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xff1a3a5c),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: cumplioMeta
                              ? Colors.cyan.withOpacity(0.5)
                              : Colors.white12,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: cumplioMeta
                                  ? Colors.cyan.withOpacity(0.2)
                                  : Colors.white12,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              cumplioMeta
                                  ? Icons.check_circle
                                  : Icons.water_drop,
                              color:
                                  cumplioMeta ? Colors.cyan : Colors.white54,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  fecha,
                                  style: const TextStyle(
                                    color: Colors.white54,
                                    fontSize: 12,
                                  ),
                                ),
                                Text(
                                  "$vasos vasos tomados",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: cumplioMeta
                                  ? Colors.cyan.withOpacity(0.2)
                                  : Colors.orange.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              cumplioMeta ? "✅ Meta" : "$vasos/$meta",
                              style: TextStyle(
                                color:
                                    cumplioMeta ? Colors.cyan : Colors.orange,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
    );
  }
}
