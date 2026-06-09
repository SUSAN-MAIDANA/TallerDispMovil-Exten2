import 'package:flutter/material.dart';

class Pantalla1Fase4 extends StatefulWidget {
  const Pantalla1Fase4({super.key});

  @override
  State<Pantalla1Fase4> createState() => _Pantalla1Fase4State();
}

class _Pantalla1Fase4State extends State<Pantalla1Fase4> {

  bool esRow = false;

  MainAxisAlignment mainAxis =
      MainAxisAlignment.center;

  CrossAxisAlignment crossAxis =
      CrossAxisAlignment.center;

  Widget botonMain(
    String texto,
    MainAxisAlignment valor,
  ) {
    bool activo = mainAxis == valor;

    return SizedBox(
      width: 95,
      height: 38,
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            mainAxis = valor;
          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor:
              activo ? Colors.blue.shade200 : Colors.grey.shade200,
          shape: const RoundedRectangleBorder(),
        ),
        child: Text(texto),
      ),
    );
  }

  Widget botonCross(
    String texto,
    CrossAxisAlignment valor,
  ) {
    bool activo = crossAxis == valor;

    return SizedBox(
      width: 95,
      height: 38,
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            crossAxis = valor;
          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor:
              activo ? Colors.blue.shade200 : Colors.grey.shade200,
          shape: const RoundedRectangleBorder(),
        ),
        child: Text(texto),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    Widget cajas = Container(
      width: 180,
      height: 180,
      color: Colors.black12,
      child: esRow
          ? Row(
              mainAxisAlignment: mainAxis,
              crossAxisAlignment: crossAxis,
              children: [
                caja("A", Colors.amber, 50),
                caja("B", Colors.green, 60),
                caja("C", Colors.blue, 50),
              ],
            )
          : Column(
              mainAxisAlignment: mainAxis,
              crossAxisAlignment: crossAxis,
              children: [
                caja("A", Colors.amber, 50),
                caja("B", Colors.green, 60),
                caja("C", Colors.blue, 50),
              ],
            ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Column y Row"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          children: [

            const SizedBox(height: 30),

            Center(child: cajas),

            const SizedBox(height: 40),

            Row(
              children: [
                const Text(
                  "Modo:",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                const Text("Column"),

                Switch(
                  value: esRow,
                  onChanged: (value) {
                    setState(() {
                      esRow = value;
                    });
                  },
                ),

                const Text("Row"),
              ],
            ),

            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "mainAxisAlignment",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 15),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                botonMain(
                  "start",
                  MainAxisAlignment.start,
                ),
                botonMain(
                  "center",
                  MainAxisAlignment.center,
                ),
                botonMain(
                  "end",
                  MainAxisAlignment.end,
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "crossAxisAlignment",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 15),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                botonCross(
                  "start",
                  CrossAxisAlignment.start,
                ),
                botonCross(
                  "center",
                  CrossAxisAlignment.center,
                ),
                botonCross(
                  "end",
                  CrossAxisAlignment.end,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget caja(
    String texto,
    Color color,
    double size,
  ) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        border: Border.all(),
      ),
      child: Text(texto),
    );
  }
}