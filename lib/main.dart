import 'package:flutter/material.dart';
// Importa el paquete principal de Flutter para construir interfaces gráficas.

void main() {
  runApp(const MyApp());
  // runApp() arranca la aplicación.
  // MyApp es el widget principal que se va a dibujar.
}

class MyApp extends StatelessWidget {
  // MyApp es un widget simple que NO cambia, por eso es StatelessWidget.
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // build() describe cómo se verá este widget en pantalla.
    return MaterialApp(
      title: "C A L C U L A D O R A ",
      debugShowCheckedModeBanner: false, // Quita la franja de "debug".
      home: const CalculatorScreen(), // Pantalla principal de la calculadora.
    );
  }
}

class CalculatorScreen extends StatelessWidget {
  // Esta clase solo construye la interfaz visual.
  const CalculatorScreen({super.key});

  // Lista con el texto de los botones
  static const List<String> buttons = [
    'C',
    '⌫',
    '%',
    '÷',
    '7',
    '8',
    '9',
    '×',
    '4',
    '5',
    '6',
    '-',
    '1',
    '2',
    '3',
    '+',
    '±',
    '0',
    '.',
    '=',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold es la estructura básica de pantalla en Flutter.
      appBar: AppBar(title: const Text("Calculadora (solo UI)")),

      // Barra superior de la app con un título.
      body: Column(
        // Column organiza widgets uno debajo del otro.
        children: [
          // ----------------------------------------------------------
          //                   PANTALLA DE LA CALCULADORA
          // ----------------------------------------------------------
          Expanded(
            flex: 3,

            // Expanded hace que este contenedor ocupe una parte del espacio vertical.
            // flex: 3 significa que tomará 3 "porciones" del espacio total.
            child: Container(
              width: double.infinity, // Ocupa TODO el ancho disponible.
              padding: const EdgeInsets.all(20), // Espacio interno.
              color: Colors.black, // Fondo negro como pantalla de calculadora.

              child: const Align(
                // Alinea el contenido dentro del contenedor.
                alignment: Alignment.bottomRight, // Abajo a la derecha.

                child: Text(
                  "0", // Texto fijo solo para mostrar algo en pantalla.
                  style: TextStyle(
                    color: Colors.white, // Texto blanco.
                    fontSize: 50, // Tamaño grande.
                  ),
                ),
              ),
            ),
          ),

          // ----------------------------------------------------------
          //                        BOTONERA
          // ----------------------------------------------------------
          Expanded(
            flex: 7,

            // Toma 7 partes del espacio total (más grande que la pantalla superior).
            child: Padding(
              padding: const EdgeInsets.all(8.0),

              // GridView.builder crea una cuadrícula dinámica.
              child: GridView.builder(
                itemCount: buttons.length, // Cantidad de botones.

                physics: const NeverScrollableScrollPhysics(),

                // Desactiva el scroll para que la cuadrícula no se mueva.
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4, // 4 columnas, como una calculadora real.
                  mainAxisSpacing: 8, // Espacio vertical entre botones.
                  crossAxisSpacing: 8, // Espacio horizontal entre botones.
                ),

                itemBuilder: (context, index) {
                  // Construye cada botón según su posición.
                  final text = buttons[index]; // Obtiene el texto del botón.

                  return Container(
                    // Container representa el botón visual (pero no hace nada).
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300, // Color del botón.
                      borderRadius: BorderRadius.circular(
                        12,
                      ), // Bordes redondeados.
                    ),

                    child: Center(
                      // Centra el texto dentro del botón.
                      child: Text(
                        text, // Texto del botón.
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold, // Texto más grueso.
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
