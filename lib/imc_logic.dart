import 'dart:math';
import 'package:imcapp/models/imc_model.dart';

class ImcLogic {

  double calcular(double peso, double estatura) {
    //IMC = Peso (Kg) / Estatura  al cuadrado (Mt).
    double estaturaMetro = estatura / 100;
    double imc = peso / (estaturaMetro * estaturaMetro);
    double factor = pow(10, 2).toDouble();

    return (imc * factor).round() / factor;
  }

  ImcModel resultado(double imc) {
    if (imc < 18.5) {
      return ImcModel.imcList[0];
    } else if (imc < 25) {
      return ImcModel.imcList[1];
    } else if (imc < 30) {
      return ImcModel.imcList[2];
    } else {
      return ImcModel.imcList[3];
    }
  }
}
