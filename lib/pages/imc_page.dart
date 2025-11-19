import 'package:flutter/material.dart';
import 'package:imcapp/imc_logic.dart';
import 'package:imcapp/models/imc_model.dart';
import 'package:imcapp/widgets/slider_custom.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ImcPage extends StatefulWidget {
  const ImcPage({super.key});

  @override
  State<ImcPage> createState() => _ImcPageState();
}

class _ImcPageState extends State<ImcPage> {
  double peso = 30;
  double estatura = 140;
  double imc = 0;
  ImcModel? modelo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calcular IMC")),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Center(
          child: Column(
            children: [
              Text("Altura:"),
              SliderCustom(
                title: estatura.toStringAsFixed(1),
                sufijo: "cm",
                color: Colors.blue,
                maxValue: 230,
                minValue: 140,
                value: estatura,
                onchanged: (v) {
                  setState(() {
                    estatura = v;
                  });
                },
              ),
              Text("Peso:"),
              SliderCustom(
                title: peso.toStringAsFixed(1),
                sufijo: "kg",
                color: Colors.blue,
                minValue: 30,
                maxValue: 165,
                value: peso,
                onchanged: (v) {
                  setState(() {
                    peso = v;
                  });
                },
              ),
              MaterialButton(
                minWidth: double.infinity,
                color: Colors.blue,
                child: Text("Calcular", style: TextStyle(color: Colors.white)),
                onPressed: () {
                  setState(() {
                    imc = ImcLogic().calcular(peso, estatura);
                    modelo = ImcLogic().resultado(imc);
                  });
                },
              ),
              SizedBox(height: 16),
              // Tarjeta
              Card(
                color: Colors.white,
                child: Column(
                  children: [
                    Text(
                      imc.toString(),
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      modelo?.titulo ?? "",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: modelo?.color ?? Colors.black,
                      ),
                    ),
                    Text(
                      modelo?.recomendacion ?? "",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                    // Imagen
                    if (modelo != null)
                      SvgPicture.asset(
                        modelo!.pathImage,
                        width: 120,
                        height: 120,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
