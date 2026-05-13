import 'package:flutter/material.dart';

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

  @override
  void dispose() {
    fullNameController.dispose();
    phoneController.dispose();
    cedulaController.dispose();
    contrasenaController.dispose();
    emailController.dispose();
    super.dispose();
  }

  InputDecoration customInput(String texto) {
    return InputDecoration(
      labelText: texto,
      filled: true,
      fillColor: Color(0xc6b4a0a0),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: Color(0xffc5b0b0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Colors.cyan,
          width: 2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff2508a9),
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

                const Text(
                  "LLENE TODOS LOS CAMPOS",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                // NOMBRE
                TextFormField(
                  controller: fullNameController,
                  decoration: customInput("Nombre Completo"),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Campo obligatorio";
                    }

                    if (value.length < 6) {
                      return "Mínimo 6 caracteres";
                    }

                    if (value.length > 50) {
                      return "Máximo 50 caracteres";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // TELEFONO
                TextFormField(
                  controller: phoneController,
                  decoration: customInput("Teléfono"),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Campo obligatorio";
                    }

                    if (int.tryParse(value) == null) {
                      return "Solo números permitidos";
                    }

                    if (value.length < 10) {
                      return "Mínimo 10 números";
                    }

                    if (value.length > 15) {
                      return "Máximo 15 números";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // CEDULA
                TextFormField(
                  controller: cedulaController,
                  decoration: customInput("Cédula"),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Ingrese su número de cédula";
                    }

                    if (int.tryParse(value) == null) {
                      return "Solo números permitidos";
                    }

                    if (value.length < 9) {
                      return "Mínimo 9 números";
                    }

                    if (value.length > 12) {
                      return "Máximo 12 números";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // CONTRASEÑA
                TextFormField(
                  controller: contrasenaController,
                  decoration: customInput("Contraseña"),
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Ingrese una contraseña";
                    }

                    if (value.length < 8) {
                      return "Mínimo 8 caracteres";
                    }

                    if (value.length > 20) {
                      return "Máximo 20 caracteres";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // EMAIL
                TextFormField(
                  controller: emailController,
                  decoration: customInput("Email"),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Ingrese su email";
                    }

                    if (!value.contains("@")) {
                      return "Email inválido";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 30),

                // BOTON ENVIAR
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyan,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      print(fullNameController.text);
                      print(phoneController.text);
                      print(cedulaController.text);
                      print(contrasenaController.text);
                      print(emailController.text);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Datos enviados correctamente",
                          ),
                        ),
                      );
                    }
                  },
                  child: const Text(
                    "Enviar Datos",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // BOTON LIMPIAR
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    fullNameController.clear();
                    phoneController.clear();
                    cedulaController.clear();
                    contrasenaController.clear();
                    emailController.clear();
                  },
                  child: const Text(
                    "Limpiar Campos",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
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
