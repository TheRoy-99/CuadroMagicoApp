import 'package:flutter/material.dart';

class CuadradoMagico extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _CuadradoMagico();
  }
}

class _CuadradoMagico extends State<CuadradoMagico> {
  // Variable dinamica
  String resultado = "";

  // Controladores para leer los números de los TextFields
  List<TextEditingController> _controllers = List.generate(
    9,
    (_) => TextEditingController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mi Cuadrado Mágico 3x3"), centerTitle: true),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Con esto dibujo un cuadro 3x3 con TextFields
          GridView.builder(
            shrinkWrap: true, // Para que el Grid se ajuste al contenido
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
            ),
            itemCount: 9,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(6.0),
                child: TextField(
                  controller: _controllers[index],
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  maxLength: 1,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    counterText: "",
                  ),
                ),
              );
            },
          ),
          SizedBox(height: 20),

          // Botón para la validación
          ElevatedButton(
            onPressed: validarCuadrado,
            child: Text("Validar cuadrado mágico"),
          ),

          SizedBox(height: 20),

          // Texto dinámico que cambia con setState
          Text(
            resultado,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  void validarCuadrado() {
    List<int> valores = [];

    //Revisar que las casillas estén llenas y sean números válidos
    for (var c in _controllers) {
      if (c.text.isEmpty) {
        setState(() {
          resultado = "Llena todas las casillas.";
        });
        return;
      }
      int? num = int.tryParse(c.text);
      if (num == null || num < 1 || num > 9) {
        setState(() {
          resultado = "Solo números entre 1 y 9.";
        });
        return;
      }
      valores.add(num);
    }

    // Validar que no se repitan
    if (valores.toSet().length != 9) {
      setState(() {
        resultado = "Los números no deben repetirse.";
      });
      return;
    }

    // Crear la matriz 3x3
    List<List<int>> matriz = [
      valores.sublist(0, 3),
      valores.sublist(3, 6),
      valores.sublist(6, 9),
    ];

    //Suma mágica
    int sumaMagica = matriz[0].reduce((a, b) => a + b);

    // Validar filas
    for (var fila in matriz) {
      if (fila.reduce((a, b) => a + b) != sumaMagica) {
        setState(() {
          resultado = "Error,no es un cuadrado mágico.";
        });
        return;
      }
    }

    // Validar columnas
    for (int j = 0; j < 3; j++) {
      int sumaCol = 0;
      for (int i = 0; i < 3; i++) {
        sumaCol += matriz[i][j];
      }
      if (sumaCol != sumaMagica) {
        setState(() {
          resultado = "Error,no es un cuadrado mágico.";
        });
        return;
      }
    }

    // Validar las diagonales
    int diag1 = matriz[0][0] + matriz[1][1] + matriz[2][2];
    int diag2 = matriz[0][2] + matriz[1][1] + matriz[2][0];
    if (diag1 != sumaMagica || diag2 != sumaMagica) {
      setState(() {
        resultado = "Error,no es un cuadrado mágico.";
      });
      return;
    }

    setState(() {
      resultado = "Es un cuadrado mágico";
    });
  }
}
