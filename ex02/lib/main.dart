import 'package:material_ui/material_ui.dart';

// Starting point. Create MyApp and never change
void main() {
  runApp(const MyApp());
}

// Is the app contener. It is a widget that never change
class MyApp extends StatelessWidget {
  // Constructor
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  // Recipe. The return contains all that has to be painted
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData(
        // Aqui los estilos GLOBALES
        // Damos un color semilla y flutter fabrica una paleta acorde (primary, secondary, surface, error, ...)
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 125, 166, 217), // azul claro
          //Fidelity: Hace que primary se parezca lo mas posible a la semilla
          dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
        ),
      ),
      home: const MyHomePage(title: 'Calculator'),
    );
  }
}

// A StatefulWidget is presented in two classes
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // LOGICA
  // Esto vivira siempre que la pantalla exista, aunque build se repinte muchas veces
  // The underscore '_' makes private the expression. It only can be used inside this class.
  // Declaro el controlador como variable de la clase
  final TextEditingController _expressionCtrl = TextEditingController(
    text: '0',
  );
  final TextEditingController _resultCtrl = TextEditingController(text: '0');

  @override
  // Metodo definido de Flutter: Libera el controlador cuando la pantalla desaparece
  void dispose() {
    _expressionCtrl.dispose();
    _resultCtrl.dispose();
    super.dispose();
  }

  void _onKeyPressed(String label) {
    debugPrint('Button pressed: $label');
  }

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
      body: //Center(
          // Center its content
          //child:
          Column(
            //Put his children one below the other
            //mainAxisAlignment: .center, // mainAxis is vertical
            //crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // El TextFiled ocupa todo el ancho por defecto
              TextField(
                controller: _expressionCtrl,
                readOnly: true,
                textAlign: TextAlign.right,
              ),
              TextField(
                controller: _resultCtrl,
                readOnly: true,
                textAlign: TextAlign.right,
              ),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      // Recibe: funcion->que hacer, child->que se ve dentro del boton
                      onPressed: () => _onKeyPressed('7'),
                      child: const Text('7'),
                    ),
                  ),
                  Expanded(
                    child: TextButton(
                      onPressed: () => _onKeyPressed('8'),
                      child: const Text('8'),
                    ),
                  ),
                  Expanded(
                    child: TextButton(
                      onPressed: () => _onKeyPressed('9'),
                      child: const Text('9'),
                    ),
                  ),
                ],
              ),
              //const Text('holi'),
            ],
          ),
      //),
    );
  }
}
