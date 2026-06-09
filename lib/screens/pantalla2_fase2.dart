import 'package:flutter/material.dart';

class Pantalla2Fase2 extends StatelessWidget {
  const Pantalla2Fase2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Elementos UI"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            const Text("Hola Flutter"),

            Row(
              children: [
                const Text("fontSize: 38"),
                Expanded(
                  child: Slider(
                    value: 38,
                    min: 10,
                    max: 60,
                    onChanged: null,
                  ),
                ),
              ],
            ),

            Row(
              children: [
                const Text("Bold"),
                Switch(
                  value: false,
                  onChanged: null,
                ),
                const Text("Italic"),
                Switch(
                  value: false,
                  onChanged: null,
                ),
              ],
            ),

            Row(
              children: [
                IconButton(
                  onPressed: null,
                  icon: const Icon(Icons.format_align_left),
                ),
                IconButton(
                  onPressed: null,
                  icon: const Icon(Icons.format_align_center),
                ),
                IconButton(
                  onPressed: null,
                  icon: const Icon(Icons.format_align_right),
                ),
              ],
            ),

            Row(
              children: [
                const Text("Color"),
                const SizedBox(width: 12),
                const CircleAvatar(),
                const SizedBox(width: 8),
                const CircleAvatar(),
                const SizedBox(width: 8),
                const CircleAvatar(),
                const SizedBox(width: 8),
                const CircleAvatar(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}