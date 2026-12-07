// lib/logic/calculator_logic.dart  — Dart puro, sin Flutter

import 'package:math_expressions/math_expressions.dart';

class CalculatorLogic {
  // Añade un carácter (dígito, ., operador) a la expression.
  String append(String expr, String input) {
    return expr + input;
  }

  // quita el último carácter; si queda vacío, devuelve '0'.
  String deleteLast(String expr) {
    if (expr.length <= 1) {
      return '0';
    }
    return expr.substring(0, expr.length - 1);
  }

  // devuelve siempre un String, nunca lanza excepción.
  String evaluate(String expr) {
    try {
      final exp = GrammarParser().parse(expr);
      // Ojo: el tipo num, solo guarda valores numericos
      final num value = RealEvaluator(ContextModel()).evaluate(exp);

      /* if (value.isNaN || value.isInfinite) return 'Error';
      //return _format(value); */
      return value.toString();
    } catch (_) {
      return 'Error'; // expresión mal formada: "5+", "*3", "2..5"
    }
  }
}
