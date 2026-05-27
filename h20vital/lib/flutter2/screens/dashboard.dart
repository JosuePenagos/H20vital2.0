import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int _vasosHoy = 0;
  int _metaDiaria = 8;
  String _nombreUsuario = '';
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargarDatos();
  }

  Future<void> _cargarDatos() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    // Cargar datos del usuario
    final doc = await FirebaseFirestore.instance
        .collection('usuarios')
        .doc(user.uid)
        .get();

    if (doc.exists) {
      setState(() {
        _nombreUsuario = doc['nombre'] ?? '';
        _metaDiaria = doc['metaDiariaVasos'] ?? 8;
      });
    }

    // Cargar vasos de hoy
    final hoy = DateTime.now();
    final fechaHoy =
        '${hoy.year}-${hoy.month.toString().padLeft(2, '0')}-${hoy.day.toString().padLeft(2, '0')}';

    final registroHoy = await FirebaseFirestore.instance
        .collection('usuarios')
        .doc(user.uid)
        .collection('historial')
        .doc(fechaHoy)
        .get();

    if (registroHoy.exists) {
      setState(() {
        _vasosHoy = registroHoy['vasos'] ?? 0;
      });
    }

    setState(() => _cargando = false);
  }

  Future<void> _agregarVaso() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final hoy = DateTime.now();
    final fechaHoy =
        '${hoy.year}-${hoy.month.toString().padLeft(2, '0')}-${hoy.day.toString().padLeft(2, '0')}';

    final nuevoTotal = _vasosHoy + 1;

    await FirebaseFirestore.instance
        .collection('usuarios')
        .doc(user.uid)
        .collection('historial')
        .doc(fechaHoy)
        .set({
      'vasos': nuevoTotal,
      'fecha': fechaHoy,
      'ultimaActualizacion': FieldValue.serverTimestamp(),
    });

    setState(() => _vasosHoy = nuevoTotal);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("💧 ¡Vaso registrado!"),
        backgroundColor: Colors.cyan,
        duration: Duration(seconds: 1),
      ),
    );
  }

  Future<void> _cerrarSesion() async {
    await FirebaseAuth.instance.signOut();
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    double progreso = _metaDiaria > 0 ? _vasosHoy / _metaDiaria : 0;
    if (progreso > 1) progreso = 1;

    return Scaffold(
      backgroundColor: const Color(0xff0a1628),
      appBar: AppBar(
        title: const Text("H2O VITAL"),
        backgroundColor: const Color(0xff0e22db),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.pushNamed(context, '/perfil'),
            tooltip: 'Mi Perfil',
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _cerrarSesion,
            tooltip: 'Cerrar sesión',
          ),
        ],
      ),
      body: _cargando
          ? const Center(child: CircularProgressIndicator(color: Colors.cyan))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Saludo
                  Text(
                    "Hola, ${_nombreUsuario.split(' ').first} 👋",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    "¿Cómo va tu hidratación hoy?",
                    style: TextStyle(color: Colors.white54, fontSize: 14),
                  ),
                  const SizedBox(height: 30),

                  // Tarjeta principal de progreso
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xff0e22db), Color(0xff00b4d8)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.cyan.withOpacity(0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "💧 Vasos de hoy",
                          style: TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "$_vasosHoy / $_metaDiaria",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 52,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        LinearProgressIndicator(
                          value: progreso,
                          backgroundColor: Colors.white24,
                          valueColor:
                              const AlwaysStoppedAnimation<Color>(Colors.white),
                          minHeight: 10,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          progreso >= 1
                              ? "🎉 ¡Meta cumplida!"
                              : "${(progreso * 100).toInt()}% de tu meta diaria",
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 13),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Botón agregar vaso
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.cyan,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: _agregarVaso,
                      icon: const Icon(Icons.add, size: 24),
                      label: const Text(
                        "REGISTRAR VASO DE AGUA",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Accesos rápidos
                  const Text(
                    "Accesos rápidos",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Expanded(
                        child: _tarjetaAcceso(
                          icono: Icons.calculate,
                          titulo: "Calculadora",
                          subtitulo: "Calcula tu meta",
                          color: Colors.purple,
                          onTap: () =>
                              Navigator.pushNamed(context, '/calculadora'),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: _tarjetaAcceso(
                          icono: Icons.history,
                          titulo: "Historial",
                          subtitulo: "Ver registros",
                          color: Colors.teal,
                          onTap: () =>
                              Navigator.pushNamed(context, '/historial'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Expanded(
                        child: _tarjetaAcceso(
                          icono: Icons.person,
                          titulo: "Mi Perfil",
                          subtitulo: "Ver mis datos",
                          color: Colors.indigo,
                          onTap: () => Navigator.pushNamed(context, '/perfil'),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: _tarjetaAcceso(
                          icono: Icons.info_outline,
                          titulo: "Consejos",
                          subtitulo: "Hidratación",
                          color: Colors.orange,
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                backgroundColor: const Color(0xff0a1628),
                                title: const Text(
                                  "💧 Consejos de hidratación",
                                  style: TextStyle(color: Colors.cyan),
                                ),
                                content: const Text(
                                  "• Bebe agua al despertar\n"
                                  "• Lleva siempre una botella\n"
                                  "• Bebe antes de sentir sed\n"
                                  "• Aumenta el consumo al ejercitarte\n"
                                  "• El agua mejora tu concentración",
                                  style: TextStyle(color: Colors.white70),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text("Cerrar",
                                        style:
                                            TextStyle(color: Colors.cyan)),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }

  Widget _tarjetaAcceso({
    required IconData icono,
    required String titulo,
    required String subtitulo,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icono, color: color, size: 30),
            const SizedBox(height: 10),
            Text(titulo,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15)),
            Text(subtitulo,
                style:
                    const TextStyle(color: Colors.white54, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
