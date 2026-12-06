// lib/logic/calculator_logic.dart  — Dart puro, sin Flutter

import 'package:math_expressions/math_expressions.dart';


class CalculatorLogic {
  // valida y añade un carácter (dígito, ., operador). 
  //Aquí van las reglas de la tabla.
  String append(String expr, String input) { ... }

  // quita el último carácter; si queda vacío, devuelve '0'.
  String deleteLast(String expr) { ... }
 
 // devuelve siempre un String, nunca lanza excepción.
  String evaluate(String expr) {
    try {
      final exp = GrammarParser().parse(expr);
      final num value = RealEvaluator(ContextModel()).evaluate(exp);

      if (value.isNaN || value.isInfinite) return 'Error';
      return _format(value);
    } catch (_) {
      return 'Error'; // expresión mal formada: "5+", "*3", "2..5"
    }
  }
}