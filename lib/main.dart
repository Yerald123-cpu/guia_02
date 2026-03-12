// Importa la librería principal de Flutter para usar widgets de Material Design
import 'package:flutter/material.dart';

// Importa la pantalla Home que creamos dentro de la carpeta screens
import 'screens/home_screen.dart';

// Función principal donde inicia la aplicación
void main() {
  runApp(const MyApp()); // Ejecuta la aplicación llamando al widget MyApp
}

// Widget principal de la aplicación
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    // MaterialApp define la configuración general de la aplicación
    return const MaterialApp(
      debugShowCheckedModeBanner: false, // Elimina la etiqueta de debug
      title: 'Libro de las Plantas', // Título general de la app
      home: PlantsBook(), // Pantalla principal de la aplicación
    );
  }
}

// Widget que representa la pantalla principal de la aplicación
class PlantsBook extends StatelessWidget {
  const PlantsBook({super.key});

  @override
  Widget build(BuildContext context) {

    // Controlador de pestañas para navegar entre diferentes secciones
    return DefaultTabController(
      length: 4, // Número de pestañas que tendrá la aplicación

      child: Scaffold(

        // Barra superior de la aplicación
        appBar: AppBar(
          backgroundColor: Colors.amber, // Color de fondo del AppBar
          title: const Text("Medicina Natural"), // Título mostrado en la barra

          // Barra de pestañas para la navegación
          bottom: const TabBar(
            tabs: [

              // Pestaña 1: Inicio
              Tab(
                icon: Icon(Icons.home),
                text: "Home",
              ),

              // Pestaña 2: Preguntas
              Tab(
                icon: Icon(Icons.question_mark),
                text: "Question",
              ),

              // Pestaña 3: Personas
              Tab(
                icon: Icon(Icons.people),
                text: "People",
              ),

              // Pestaña 4: Información
              Tab(
                icon: Icon(Icons.info),
                text: "Info",
              ),
            ],
          ),
        ),

        // Contenido que se mostrará al cambiar de pestaña
        body: const TabBarView(
          children: [

            // Pantalla principal importada desde home_screen.dart
            HomeScreen(),

            // Contenido temporal para las otras pestañas
            Center(child: Text("Question")),
            Center(child: Text("People")),
            Center(child: Text("Info")),
          ],
        ),
      ),
    );
  }
}