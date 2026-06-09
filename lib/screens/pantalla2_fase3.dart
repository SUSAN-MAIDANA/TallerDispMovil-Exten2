import 'package:flutter/material.dart';

class Pantalla2Fase3 extends StatelessWidget {
  const Pantalla2Fase3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: AppBar(
          title: const Text("Elementos UI"),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 25,
        ),
        child: Column(
          children: [
            const SizedBox(height: 100),

            const Center(
              child: Text(
                "Hola Flutter",
                style: TextStyle(
                  fontSize: 38,
                  color: Colors.blue,
                ),
              ),
            ),

            const SizedBox(height: 70),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "fontSize: 38",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Slider(
              value: 38,
              min: 20,
              max: 60,
              onChanged: (value) {},
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Bold:",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Switch(
                  value: false,
                  onChanged: (value) {},
                ),

                const SizedBox(width: 15),

                const Text(
                  "Italic:",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Switch(
                  value: false,
                  onChanged: (value) {},
                ),
              ],
            ),

            const SizedBox(height: 20),

            Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.black12,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.format_align_left,
                    ),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.format_align_center,
                    ),
                    color: Colors.blue,
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.format_align_right,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Color:",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                    border: Border.all(),
                  ),
                ),

                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    shape: BoxShape.circle,
                    border: Border.all(),
                  ),
                ),

                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                    border: Border.all(),
                  ),
                ),

                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                    border: Border.all(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}