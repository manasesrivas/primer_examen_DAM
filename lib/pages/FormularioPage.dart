import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PageFormulario extends StatefulWidget {
  const PageFormulario({super.key});

  @override
  State<PageFormulario> createState() => _FormularioState();

  // necesito usar tambien GlobalKey<FormState>
  // teclado numerico
}

class _FormularioState extends State<PageFormulario> {
  final nombreCompleto = TextEditingController();
  final correo = TextEditingController();
  final edad = TextEditingController();
  final procedencia = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    nombreCompleto.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro')),
      body: Container(
        // height: 400,
        padding: EdgeInsets.all(10),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextFormField(
                controller: nombreCompleto,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El nombre completo es obligatorio';
                  }
                  if (value.length < 5) {
                    return 'El campo debe contener al menos 5 caracteres';
                  }
                  return null;
                },
                decoration: const InputDecoration(
                  labelText: 'Nombre',
                  border: OutlineInputBorder(),
                ),
              ),
              TextFormField(
                controller: correo,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El Email es obligatorio';
                  }
                  if (!value.contains('@') || !value.contains('.')) {
                    return 'El correo electronico debe contener "@" y "."';
                  }
                  return null;
                },
                decoration: const InputDecoration(
                  labelText: 'Correo Electronico',
                  border: OutlineInputBorder(),
                ),
              ),
              TextFormField(
                controller: edad,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'La edad es obligatoria';
                  }
                  int edad = int.tryParse(value ?? '') ?? 0;
                  if (edad < 15 || edad >= 80) {
                    return 'La edad debe estar entre 15 y 80 años';
                  }
                  return null;
                },
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Edad',
                  border: OutlineInputBorder(),
                ),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
              TextFormField(
                controller: procedencia,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'La procedencia es obligatorio';
                  }
                  if (value.length < 5) {
                    return 'Debe tener al menos 5 caracteres';
                  }
                  return null;
                },
                decoration: const InputDecoration(
                  labelText: 'Institucion de procedencia',
                  border: OutlineInputBorder(),
                ),
              ),
              ElevatedButton(onPressed: send, child: const Text('Registrar')),
            ],
          ),
        ),
      ),
    );
  }

  void send() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: const Text('datos ingresados correctamente'), duration: Duration(seconds: 2),)
      );
      Navigator.pushNamed(
        context,
        '/resumen',
        arguments: {
          'nombre': nombreCompleto.text,
          'correo': correo.text,
          'edad': edad.text,
          'procedencia': procedencia.text,
        },
      );
    }
  }
}
