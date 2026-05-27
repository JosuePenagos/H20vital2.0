import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BasicForm extends StatefulWidget {
  const BasicForm({super.key});

  @override
  State<BasicForm> createState() => _BasicFormState();
}

class _BasicFormState extends State<BasicForm> {
  final _formKey = GlobalKey<FormState>();
  final fullNameController = TextEditingController();
  final phoneController = TextEditingController();
  final cedulaController = TextEditingController();
  final contrasenaController = TextEditingController();
  final emailController = TextEditingController();
  bool _cargando = false;

  @override
  void dispose() {
    fullNameController.dispose();
    phoneController.dispose();
    cedulaController.dispose();
    contrasenaController.dispose();
    emailController.dispose();
    super.dispose();
  }

  InputDecoration customInput(String texto, IconData icono) {
    return InputDecoration(
      labelText: texto,
      prefixIcon: Icon(icono, color: Colors.cyan),
      filled: true,
      fillColor: const Color(0xff1a3a5c),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: Colors.white24),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: Colors.cyan, width: 2),
      ),
    );
  }

  Future<void> _registrar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _cargando = true);

    try {
      // Crear usuario en Firebase Auth
      UserCredential credencial = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: contrasenaController.text.trim(),
      );

      // Guardar datos adicionales en Firestore
      await FirebaseFirestore.instance
          .collection('usuarios')
          .doc(credencial.user!.uid)
          .set({
        'nombre': fullNameController.text.trim(),
        'telefono': phoneController.text.trim(),
        'cedula': cedulaController.text.trim(),
        'email': emailController.text.trim(),
        'fechaRegistro': FieldValue.serverTimestamp(),
        'metaDiariaVasos': 8,
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("¡Cuenta creada exitosamente!"),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pushReplacementNamed(context, '/dashboard');
      }
    } on FirebaseAuthException catch (e) {
      String mensaje = 'Error al registrarse';
      if (e.code == 'email-already-in-use') {
        mensaje = 'Ya existe una cuenta con ese email';
      } else if (e.code == 'weak-password') {
        mensaje = 'La contraseña es muy débil';
      } else if (e.code == 'invalid-email') {
        mensaje = 'Email inválido';
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(mensaje), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _cargando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0a1628),
      appBar: AppBar(
        title: const Text("Registro H2O VITAL"),
        backgroundColor: const Color(0xff0e22db),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Icon(Icons.person_add, color: Colors.cyan, size: 60),
                const SizedBox(height: 10),
                const Text(
                  "CREAR CUENTA",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                TextFormField(
                  controller: fullNameController,
                  decoration: customInput("Nombre Completo", Icons.person),
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Campo obligatorio";
                    if (value.length < 6) return "Mínimo 6 caracteres";
                    if (value.length > 50) return "Máximo 50 caracteres";
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: phoneController,
                  decoration: customInput("Teléfono", Icons.phone),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Campo obligatorio";
                    if (int.tryParse(value) == null) return "Solo números";
                    if (value.length < 10) return "Mínimo 10 números";
                    if (value.length > 15) return "Máximo 15 números";
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: cedulaController,
                  decoration: customInput("Cédula", Icons.badge),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Campo obligatorio";
                    if (int.tryParse(value) == null) return "Solo números";
                    if (value.length < 9) return "Mínimo 9 números";
                    if (value.length > 12) return "Máximo 12 números";
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: emailController,
                  decoration: customInput("Email", Icons.email),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Campo obligatorio";
                    if (!value.contains("@")) return "Email inválido";
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: contrasenaController,
                  decoration: customInput("Contraseña", Icons.lock),
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Campo obligatorio";
                    if (value.length < 8) return "Mínimo 8 caracteres";
                    if (value.length > 20) return "Máximo 20 caracteres";
                    return null;
                  },
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.cyan,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: _cargando ? null : _registrar,
                    child: _cargando
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            "CREAR CUENTA",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/login'),
                  child: const Text(
                    "¿Ya tienes cuenta? Inicia sesión",
                    style: TextStyle(color: Colors.cyan),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
