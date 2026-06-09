import 'package:flutter/material.dart';

class ContainerScreen extends StatefulWidget {
  const ContainerScreen({super.key});

  @override
  State<ContainerScreen> createState() => _ContainerScreenState();
}

class _ContainerScreenState extends State<ContainerScreen> {
  double width = 150;
  double height = 150;
  double borderRadius = 20;
  Color color = Colors.amber;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Container"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 20),

                Center(
                  child: SizedBox(
                    width: width,
                    height: height,
                    child: Container(
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(borderRadius),
                      ),
                      child: const Center(
                        child: Text("Container"),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Ancho (Width): ${width.toInt()} px",
                  ),
                ),

                Slider(
                  value: width,
                  min: 0,
                  max: 250,
                  activeColor: Colors.blue,
                  onChanged: (value) {
                    setState(() {
                      width = value;
                    });
                  },
                ),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Alto (Height): ${height.toInt()} px",
                  ),
                ),

                Slider(
                  value: height,
                  min: 0,
                  max: 250,
                  activeColor: Colors.blue,
                  onChanged: (value) {
                    setState(() {
                      height = value;
                    });
                  },
                ),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "BorderRadius: ${borderRadius.toInt()} px",
                  ),
                ),

                Slider(
                  value: borderRadius,
                  min: 0,
                  max: 150,
                  activeColor: Colors.blue,
                  onChanged: (value) {
                    setState(() {
                      borderRadius = value;
                    });
                  },
                ),

                const SizedBox(height: 10),

                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Color:"),
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      onPressed: () {
                        setState(() {
                          color = Colors.red;
                        });
                      },
                      icon: const Icon(Icons.circle),
                      iconSize: 45,
                      color: Colors.red,
                    ),

                    IconButton(
                      onPressed: () {
                        setState(() {
                          color = Colors.amber;
                        });
                      },
                      icon: const Icon(Icons.circle),
                      iconSize: 45,
                      color: Colors.amber,
                    ),

                    IconButton(
                      onPressed: () {
                        setState(() {
                          color = Colors.green;
                        });
                      },
                      icon: const Icon(Icons.circle),
                      iconSize: 45,
                      color: Colors.green,
                    ),

                    IconButton(
                      onPressed: () {
                        setState(() {
                          color = Colors.blue;
                        });
                      },
                      icon: const Icon(Icons.circle),
                      iconSize: 45,
                      color: Colors.blue,
                    ),
                  ],
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}