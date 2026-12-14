// lib/logic/calculator_logic.dart  — Dart puro, sin Flutter

import 'package:math_expressions/math_expressions.dart';

class CalculatorLogic {
  // Añade un carácter (dígito, ., operador) a la expression.
  String append(String expr, String input) {
    if (expr == '0') {
      if (input.contains('.')) return expr + input;
      return input;
    }
    return expr + input;
  }

  // quita el último carácter; si queda vacío, devuelve '0'.
  String deleteLast(String expr) {
    if (expr.length <= 1) {
      return '0';
    }
    return expr.substring(0, expr.length - 1);
  }

  // metodo privado para eliminar el decimal si es .0
  String _format(num value) {
    // Si el numero es igual a si mismo sin decimales, es entero
    if (value == value.truncateToDouble() && value.abs() < 1e15) {
      return value.toInt().toString();
    }
    return value.toString();
  }

  // devuelve siempre un String, nunca lanza excepción.
  String evaluate(String expr) {
    try {
      // Devuelve la expresion parseada o lanza exception *7, 5=, 2..5)
      final exp = GrammarParser().parse(expr);
      // Evalua la expresion
      // El tipo num solo guarda valores numericos (o NaN, Ifinity)
      final num value = RealEvaluator(ContextModel()).evaluate(exp);
      // Reviso que value no sea un NaN o un Infinity
      if (value.isNaN || value.isInfinite) return 'Error';
      //Limpio el decimal si es .0
      return _format(value);
    } catch (_) {
      // Cazamos las exceptions para reportar un error msg
      return 'Error'; // expresión mal formada: "5+", "*3", "2..5"
    }
  }
}
