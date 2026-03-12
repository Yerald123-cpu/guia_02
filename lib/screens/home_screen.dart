import 'package:flutter/material.dart';

// Clase principal de la pantalla Home
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Permite hacer scroll si hay muchos widgets
      body: SingleChildScrollView(
        child: Column(
          children: [

            // TARJETAS DE PLANTAS (Actividad 1)
            PlantsCard(context),
            PlantsCard(context),
            PlantsCard(context),

            const SizedBox(height: 30),

            // EJEMPLOS DE WIDGETS (Actividad 2)

            const Text(
              "Ejemplos de Widgets",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // WIDGET TEXT
            const Text(
              "Hola Flutter",
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            // WIDGET ROW
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.star, color: Colors.yellow),
                Icon(Icons.star, color: Colors.yellow),
                Icon(Icons.star, color: Colors.yellow),
              ],
            ),

            const SizedBox(height: 20),

            // WIDGET CONTAINER
            Container(
              width: 200,
              height: 100,
              color: Colors.blue,
            ),

            const SizedBox(height: 20),

            // WIDGET COLUMN
            Column(
              children: const [
                Text("Primero"),
                Text("Segundo"),
                Text("Tercero"),
              ],
            ),

            const SizedBox(height: 20),

            // WIDGET STACK
            Stack(
              alignment: Alignment.center,
              children: [

                Container(
                  width: 150,
                  height: 150,
                  color: Colors.green,
                ),

                const Text(
                  "Encima",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),

              ],
            ),

            const SizedBox(height: 40),

          ],
        ),
      ),
    );
  }

  // Widget reutilizable para mostrar una tarjeta de planta
  Widget PlantsCard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),

      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: 125,

        child: Card(
          child: Row(
            children: [

              // Imagen de la planta
              Container(
                height: 125,
                width: 100,

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),

                  child: Image.network(
                    "https://www.recetasnestle.com.ec/sites/default/files/srh_recipes/40b1d8fd03c34bffcc3bbad4db0dcf1a.jpg",
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(width: 20),

              // Información de la planta
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Planta",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.brown,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Container(
                    height: 15,
                    width: 95,
                    color: Colors.orange,

                    child: const Center(
                      child: Text(
                        "Herbal",
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ),

                ],
              )

            ],
          ),
        ),
      ),
    );
  }
} 