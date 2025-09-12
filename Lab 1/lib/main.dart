import 'package:flutter/material.dart';

void main() {
  runApp(VitezaMedieApp());
}

class VitezaMedieApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator Viteză Medie',
      home: VitezaMediePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class VitezaMediePage extends StatefulWidget {
  @override
  _VitezaMediePageState createState() => _VitezaMediePageState();
}

class _VitezaMediePageState extends State<VitezaMediePage> {
  final TextEditingController _distantaController = TextEditingController();
  final TextEditingController _oreController = TextEditingController();
  final TextEditingController _minuteController = TextEditingController(text: "0");
  String _rezultat = "";

  void _calculeazaViteza() {
    double? distanta = double.tryParse(_distantaController.text);
    double? ore = double.tryParse(_oreController.text);
    double? minute = double.tryParse(_minuteController.text);

    if (distanta != null && ore != null && minute != null) {
      double timpTotal = ore + (minute / 60);
      if (timpTotal > 0) {
        double viteza = distanta / timpTotal;
        setState(() {
          _rezultat = "Viteza medie: ${viteza.toStringAsFixed(2)} km/h";
        });
        return;
      }
    }
    setState(() {
      _rezultat = "Introduceți valori corecte!";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculator Viteză Medie"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _distantaController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Distanța (km)"),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _oreController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(labelText: "Ore"),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _minuteController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(labelText: "Minute"),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _calculeazaViteza,
              child: Text("Calculează"),
            ),
            SizedBox(height: 20),
            Text(
              _rezultat,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
