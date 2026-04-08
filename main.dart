import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
  home: GasolinaApp(),
));

class GasolinaApp extends StatefulWidget {
  @override
  _GasolinaAppState createState() => _GasolinaAppState();
}

class _GasolinaAppState extends State<GasolinaApp> {

  final TextEditingController _etanolController = TextEditingController();
  final TextEditingController _gasolinaController = TextEditingController();

  String _resultado = "";

  static const Color corFundo = Color(0xFF123A52); 
  static const Color corCard = Color(0xFFFAAC42); 
  static const Color corPrimaria = Color(0xFFC9882D);
  static const Color corSecundaria = Color(0xFF0B1E2D); 
  static const Color corTexto = Color.fromARGB(255, 179, 205, 246);
  static const Color corTextoCinza = Color(0xFF9BB3C7);
  static const Color corBorda = Color(0xFF1F5A7A);


  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: corFundo,

      appBar: AppBar(
        backgroundColor: corCard,
        title: Text(
          "Calculadora de Combustível",
          style: TextStyle(color: corSecundaria),
        ),
      ),

      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [

            Text(
              "Bem-vindo à Calculadora de Combustíveis⛽",
              style: TextStyle(fontSize: 18, color: corPrimaria),
            ),

            SizedBox(height: 30),

            TextField(
              controller: _etanolController,
              decoration: InputDecoration(
                labelText: "⛽Preço do Etanol",
                labelStyle: TextStyle(color: corPrimaria),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: corBorda),
                ),
              ),
              keyboardType: TextInputType.number,
            ),

            SizedBox(height: 16),

            TextField(
              controller: _gasolinaController,
              decoration: InputDecoration(
                labelText: "⛽Preço da Gasolina",
                labelStyle: TextStyle(color: corTextoCinza),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: corBorda),
                ),
              ),
              keyboardType: TextInputType.number,
            ),

            SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: corPrimaria,
              ),
              
              onPressed: _calcular,
              child: Text("Calcular"),
            ),

            SizedBox(height: 30),

            Text(
              _resultado,
              style: TextStyle(fontSize: 16, color: corTexto),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}