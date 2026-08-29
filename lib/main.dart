import 'package:flutter/material.dart';
import 'package:primer_examen/pages/ResumenPage.dart';

import 'pages/FormularioPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // home: const PageFormulario(),
      home: const MyHomePage(),
      routes: {
        '/home': (context) => const MyHomePage(),
        '/registration': (context) => const PageFormulario(),
        '/resumen': (context) => const ResumenPage(),
      },
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inicio', softWrap: true)),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(10),
            child: Image(image: AssetImage('assets/san-fransisco-4.png')),
          ),
          Text(
            'Registro de capaciontaciones teconologicas',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
            textAlign: TextAlign.center,
          ),
          Text(
            'Registra tus datos para participar en nuestra procimas actividades de formacion',
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PageFormulario()),
              ),
            },
            // onPressed: onPressedRegistrarParticipante(context),
            child: const Text('Registrar participante'),
          ),
        ],
      ),
    );
  }

  void onPressedRegistrarParticipante(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PageFormulario()),
    );
  }
}
