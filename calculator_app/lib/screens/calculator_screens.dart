// lib/screens/calculator_screen.dart
import 'package:material_ui/material_ui.dart';
import 'package:calculator_app/widgets/calc_button.dart';
import 'package:calculator_app/logic/calculator_logic.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key, required this.title});

  final String title;

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  // Guarda la expression
  String _expression = '0';

  // 'TextEditingController' es la class y '_expressionCtrl' es su objeto que guardo en la pantalla
  final TextEditingController _expressionCtrl = TextEditingController(
    text: '0',
  );
  final TextEditingController _resultCtrl = TextEditingController(text: '0');

  // Creo un objeto de la class CalculatorLogic para acceder a la logica.
  // Dart deduce solo el tipo viendo lo que hay a la derecha.
  final _logic = CalculatorLogic();

  // 3. CICLO DE VIDA
  @override
  // Metodo definido de Flutter: Libera el controlador cuando la pantalla desaparece
  void dispose() {
    _expressionCtrl.dispose();
    _resultCtrl.dispose();
    super.dispose();
  }

  // Es el dispatcher, manda cada pulsacion a su logica
  void _onButtonPressed(String label) {
    debugPrint('Button pressed: $label');
    switch (label) {
      case 'AC':
        _expression = '0';
        _resultCtrl.text = '0';
      case 'C':
        _expression = _logic.deleteLast(_expression);
      case '=':
        _expression = _logic.evaluate(_expression);
        _resultCtrl.text = _expression;
      default:
        _expression = _logic.append(_expression, label);
    }
    _expressionCtrl.text = _expression;
  }

  // 5. BUILD (va al final y pinta usando las variables)
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // con el prefijo 'on' obtengo el color que dibuja bien sobre primary
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        centerTitle: true,
        // ve al tema global que definí en MaterialApp y dame su color primary". Así es como un widget lee el estilo global.
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Text(widget.title),
      ),
      body: SafeArea(
        // Evita que el contenido quede bajo el notch o la barra del sistema
        child: Column(
          //Put his children one below the other
          children: [
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  // El TextFiled ocupa todo el ancho por defecto
                  TextField(
                    // Para mostrar, no para escribir. El TextFild escucha todo el tiemo a su controller y si algo cambia, repinta solo el TextField.
                    controller: _expressionCtrl,
                    readOnly: true, // Impide que salga el teclado del sistema
                    textAlign: TextAlign.right,
                    decoration: const InputDecoration(border: InputBorder.none),
                  ),
                  TextField(
                    controller: _resultCtrl,
                    readOnly: true,
                    textAlign: TextAlign.right,
                    decoration: const InputDecoration(border: InputBorder.none),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 5, // Parámetro de Expanded que reparte el espacio en esa proporción
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CalcButton(label: '7', onPressed: _onButtonPressed),
                        CalcButton(label: '8', onPressed: _onButtonPressed),
                        CalcButton(label: '9', onPressed: _onButtonPressed),
                        CalcButton(label: 'C', onPressed: _onButtonPressed),
                        CalcButton(label: 'AC', onPressed: _onButtonPressed),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CalcButton(label: '4', onPressed: _onButtonPressed),
                        CalcButton(label: '5', onPressed: _onButtonPressed),
                        CalcButton(label: '6', onPressed: _onButtonPressed),
                        CalcButton(label: '+', onPressed: _onButtonPressed),
                        CalcButton(label: '-', onPressed: _onButtonPressed),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CalcButton(label: '1', onPressed: _onButtonPressed),
                        CalcButton(label: '2', onPressed: _onButtonPressed),
                        CalcButton(label: '3', onPressed: _onButtonPressed),
                        CalcButton(label: '*', onPressed: _onButtonPressed),
                        CalcButton(label: '/', onPressed: _onButtonPressed),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CalcButton(label: '0', onPressed: _onButtonPressed),
                        CalcButton(label: '.', onPressed: _onButtonPressed),
                        CalcButton(label: '00', onPressed: _onButtonPressed),
                        CalcButton(label: '=', onPressed: _onButtonPressed),
                        CalcButton(label: '', onPressed: _onButtonPressed),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
