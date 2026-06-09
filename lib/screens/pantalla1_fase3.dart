import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Pantalla1Fase3 extends StatelessWidget {
  const Pantalla1Fase3({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        extendBodyBehindAppBar: false,
        appBar: AppBar(
          title: const Text("Column y Row"),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            children: [
              const SizedBox(height: 40),

              Center(
                child: Column(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.amber,
                        border: Border.all(color: Colors.black),
                      ),
                      child: const Text("A"),
                    ),

                    Container(
                      width: 60,
                      height: 60,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        border: Border.all(color: Colors.black),
                      ),
                      child: const Text("B"),
                    ),

                    Container(
                      width: 50,
                      height: 50,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        border: Border.all(color: Colors.black),
                      ),
                      child: const Text("C"),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 70),

              Row(
                children: [
                  const Text(
                    "Modo:",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  const Text("Column"),
                  Switch(value: false, onChanged: (value) {}),
                  const Text("Row"),
                ],
              ),

              const SizedBox(height: 20),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "mainAxisAlignment",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _boton("start", false),
                  _boton("center", true),
                  _boton("end", false),
                ],
              ),

              const SizedBox(height: 25),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "crossAxisAlignment:",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _boton("start", false),
                  _boton("center", true),
                  _boton("end", false),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _boton(String texto, bool activo) {
    return SizedBox(
      width: 95, // lo subí de 75 a 95
      height: 38,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: activo ? Colors.blue.shade200 : Colors.grey.shade200,
          foregroundColor: Colors.black,
          elevation: 1,
          shape: const RoundedRectangleBorder(),
          padding: EdgeInsets.zero, // quita padding extra
          textStyle: const TextStyle(fontSize: 13), // letra más chica
        ),
        child: Text(texto),
      ),
    );
  }
}