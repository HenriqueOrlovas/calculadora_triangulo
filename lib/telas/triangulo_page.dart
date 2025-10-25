import 'package:flutter/material.dart';
import '../calculo/calculo_triangulo.dart';

class TrianguloPage extends StatefulWidget {
  State createState() {
    return TrianguloPageState();
  }
}

class TrianguloPageState extends State {
  var base = TextEditingController();
  var altura = TextEditingController();
  var resultado = "";

  void calcular() {
    var b = double.parse(base.text);
    var h = double.parse(altura.text);
    var calc = CalculoTriangulo();
    var area = calc.calcular(b, h);
    setState(() {
      resultado = "Área: " + area.toString();
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Área do Triângulo")),
      body: Column(
        children: [
          TextField(
            controller: base,
            decoration: InputDecoration(labelText: "Base"),
          ),
          TextField(
            controller: altura,
            decoration: InputDecoration(labelText: "Altura"),
          ),
          ElevatedButton(
            onPressed: calcular,
            child: Text("Calcular"),
          ),
          Text(resultado),
        ],
      ),
    );
  }
}
