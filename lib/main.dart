import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Dismissible(
            key: const Key("item"),

            // SWIPE → eliminar
            onDismissed: (direction) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Elemento eliminado")),
              );
            },

            // TAP → mostrar mensaje
            child: GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Tocaste el elemento")),
                );
              },

              child: Container(
                padding: const EdgeInsets.all(20),
                color: const Color.fromARGB(255, 185, 0, 0),
                child: const Text(
                  "deslíza",
                  style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
