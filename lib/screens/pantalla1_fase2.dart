import 'package:flutter/material.dart';

class Pantalla1Fase2 extends StatelessWidget {
  const Pantalla1Fase2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Column y Row"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [

            Container(
              child: const Text("A"),
            ),

            Container(
              child: const Text("B"),
            ),

            Container(
              child: const Text("C"),
            ),

            const Text("Modo"),

            Row(
              children: [
                const Text("Column"),
                Switch(
                  value: false,
                  onChanged: null,
                ),
                const Text("Row"),
              ],
            ),

            const Text("mainAxisAlignment"),

            Row(
              children: [
                ElevatedButton(
                  onPressed: null,
                  child: const Text("start"),
                ),
                ElevatedButton(
                  onPressed: null,
                  child: const Text("center"),
                ),
                ElevatedButton(
                  onPressed: null,
                  child: const Text("end"),
                ),
              ],
            ),

            const Text("crossAxisAlignment"),

            Row(
              children: [
                ElevatedButton(
                  onPressed: null,
                  child: const Text("start"),
                ),
                ElevatedButton(
                  onPressed: null,
                  child: const Text("center"),
                ),
                ElevatedButton(
                  onPressed: null,
                  child: const Text("end"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}