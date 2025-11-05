import 'package:flutter/material.dart';

void main() { // Punto de entrada de la aplicación
  runApp(const MyApp()); // Inicia la app con MyApp como widget raíz
}

class MyApp extends StatelessWidget { // Widget sin estado que no cambia
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) { // Método que construye la UI
    return MaterialApp( // Widget raíz que configura la app
      title: 'Navegación App', // Título de la aplicación
      theme: ThemeData( // Tema visual de la app
        primarySwatch: Colors.blue, // Color principal azul
      ),
      home: const PantallaInicio(), // Pantalla inicial
    );
  }
}

class PantallaInicio extends StatelessWidget { // Primera pantalla de la app
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) { // Construye la pantalla
    return Scaffold( // Estructura base con AppBar y body
      appBar: AppBar( // Barra superior
        title: const Text('Pantalla de Inicio'), // Título de la barra
      ),
      body: Center( // Centra el contenido
        child: Column( // Apila widgets verticalmente
          mainAxisAlignment: MainAxisAlignment.center, // Centra en el eje vertical
          children: [ // Lista de widgets hijos
            const Text( // Texto de bienvenida
              'Bienvenido a la App',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold), // Estilo del texto
            ),
            const SizedBox(height: 30), // Espaciado vertical de 30 píxeles
            ElevatedButton( // Botón elevado
              onPressed: () { // Función que se ejecuta al presionar
                Navigator.push( // Navega a una nueva pantalla
                  context, // Contexto actual
                  MaterialPageRoute( // Ruta con animación material
                    builder: (context) => const PantallaDetalle(), // Construye la pantalla de destino
                  ),
                );
              },
              child: const Text('Ir a Detalle'), // Texto del botón
            ),
            const SizedBox(height: 15), // Espaciado vertical de 15 píxeles
            ElevatedButton( // Segundo botón elevado
              onPressed: () { // Función al presionar
                Navigator.push( // Navega a pantalla de perfil
                  context, // Contexto actual
                  MaterialPageRoute( // Ruta con animación
                    builder: (context) => const PantallaPerfil(), // Construye pantalla de perfil
                  ),
                );
              },
              child: const Text('Ir a Perfil'), // Texto del botón
            ),
          ],
        ),
      ),
    );
  }
}

class PantallaDetalle extends StatelessWidget { // Segunda pantalla
  const PantallaDetalle({super.key});

  @override
  Widget build(BuildContext context) { // Construye la pantalla de detalle
    return Scaffold( // Estructura base
      appBar: AppBar( // Barra superior con flecha de regreso automática
        title: const Text('Detalle'), // Título
      ),
      body: Center( // Centra el contenido
        child: Column( // Columna vertical
          mainAxisAlignment: MainAxisAlignment.center, // Centra verticalmente
          children: [ // Widgets hijos
            const Text( // Texto de título
              'Pantalla de Detalle',
              style: TextStyle(fontSize: 24), // Tamaño de fuente 24
            ),
            const SizedBox(height: 30), // Espaciado
            ElevatedButton( // Botón para regresar
              onPressed: () { // Al presionar
                Navigator.pop(context); // Regresa a la pantalla anterior
              },
              child: const Text('Regresar'), // Texto del botón
            ),
          ],
        ),
      ),
    );
  }
}

class PantallaPerfil extends StatelessWidget { // Tercera pantalla
  const PantallaPerfil({super.key});

  @override
  Widget build(BuildContext context) { // Construye la pantalla de perfil
    return Scaffold( // Estructura base
      appBar: AppBar( // Barra superior
        title: const Text('Perfil'), // Título
      ),
      body: Center( // Centra el contenido
        child: Column( // Columna vertical
          mainAxisAlignment: MainAxisAlignment.center, // Centra verticalmente
          children: [ // Widgets hijos
            const Icon(Icons.person, size: 100, color: Colors.blue), // Ícono de persona grande y azul
            const SizedBox(height: 20), // Espaciado
            const Text( // Texto
              'Perfil de Usuario',
              style: TextStyle(fontSize: 24), // Tamaño de fuente
            ),
            const SizedBox(height: 30), // Espaciado
            ElevatedButton( // Botón de regreso
              onPressed: () { // Al presionar
                Navigator.pop(context); // Regresa a la pantalla anterior
              },
              child: const Text('Regresar'), // Texto del botón
            ),
          ],
        ),
      ),
    );
  }
}