import 'package:flutter/material.dart';

class Pantalla2Fase4 extends StatefulWidget {
  const Pantalla2Fase4({super.key});

  @override
  State<Pantalla2Fase4> createState() =>
      _Pantalla2Fase4State();
}

class _Pantalla2Fase4State
    extends State<Pantalla2Fase4> {

  double fontSize = 38;

  bool bold = false;

  bool italic = false;

  Color colorTexto = Colors.blue;

  TextAlign alineacion = TextAlign.center;

  Widget colorBoton(Color color) {
    return GestureDetector(
      onTap: () {
        setState(() {
          colorTexto = color;
        });
      },
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Elementos UI"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 25,
        ),
        child: Column(
          children: [

            const SizedBox(height: 90),

            SizedBox(
              width: double.infinity,
              child: Text(
                "Hola Flutter",
                textAlign: alineacion,
                style: TextStyle(
                  fontSize: fontSize,
                  color: colorTexto,
                  fontWeight:
                      bold ? FontWeight.bold : FontWeight.normal,
                  fontStyle:
                      italic ? FontStyle.italic : FontStyle.normal,
                ),
              ),
            ),

            const SizedBox(height: 60),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "fontSize: ${fontSize.toInt()}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Slider(
              value: fontSize,
              min: 20,
              max: 60,
              onChanged: (value) {
                setState(() {
                  fontSize = value;
                });
              },
            ),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              children: [

                const Text("Bold"),

                Switch(
                  value: bold,
                  onChanged: (value) {
                    setState(() {
                      bold = value;
                    });
                  },
                ),

                const SizedBox(width: 15),

                const Text("Italic"),

                Switch(
                  value: italic,
                  onChanged: (value) {
                    setState(() {
                      italic = value;
                    });
                  },
                ),
              ],
            ),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              children: [

                IconButton(
                  onPressed: () {
                    setState(() {
                      alineacion =
                          TextAlign.left;
                    });
                  },
                  icon: const Icon(
                    Icons.format_align_left,
                  ),
                ),

                IconButton(
                  onPressed: () {
                    setState(() {
                      alineacion =
                          TextAlign.center;
                    });
                  },
                  icon: const Icon(
                    Icons.format_align_center,
                  ),
                  color: Colors.blue,
                ),

                IconButton(
                  onPressed: () {
                    setState(() {
                      alineacion =
                          TextAlign.right;
                    });
                  },
                  icon: const Icon(
                    Icons.format_align_right,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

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
              mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,
              children: [
                colorBoton(Colors.red),
                colorBoton(Colors.black),
                colorBoton(Colors.green),
                colorBoton(Colors.blue),
              ],
            ),
          ],
        ),
      ),
    );
  }
}