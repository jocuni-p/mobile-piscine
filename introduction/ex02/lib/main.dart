import 'package:material_ui/material_ui.dart';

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
    /* Este orden es una convención, no una obligación: Dart no exige ninguna posición. Lo importante es que la lógica viva en métodos con nombre, no desperdigada dentro del árbol de widgets. */
	
  //1. VARIABLES DE ESTADO (los datos que cambian)
  // The underscore '_' makes private the expression. It only can be used inside this file.

  // 2. CONTROLADORES Y OBJETOS DE APOYO
  // Declaro los controladores como variables de la clase
  final TextEditingController _expressionCtrl = TextEditingController(
    text: '0',
  );
  final TextEditingController _resultCtrl = TextEditingController(text: '0');
  
  // 3. CICLO DE VIDA
  @override
  // Metodo definido de Flutter: Libera el controlador cuando la pantalla desaparece
  void dispose() {
    _expressionCtrl.dispose();
    _resultCtrl.dispose();
    super.dispose();
  }

  // 4. METODOS DE LÓGICA (los que reaccionan a eventos y llaman a setState)
  void _onKeyPressed(String label) {
    debugPrint('Button pressed: $label');
  }

  Widget _key(String label) {
    if (label.isEmpty) {
      return Expanded(
        // SizedBox: widget que ocupa espacio sin dibujar nada
        child: const SizedBox(),
      );
    }
    // Lo guardo como variable de la funcion, solo para acortar su llamada
    final colors = Theme.of(context).colorScheme;

    // Flag para identificar las teclas de borrar
    /* bool isClearKey = false;
    // Variable para etiquetar operadores
    if (label == 'C' || label == 'AC') {
      isClearKey = true;
    } */
    final bool isClearKey = label == 'C' || label == 'AC';

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: TextButton(
          // Recibe: funcion->que hacer, child->que se ve dentro del boton
          onPressed: () => _onKeyPressed(label),
          style: TextButton.styleFrom(
            minimumSize: Size.zero, // sin tamaño mínimo
            padding: EdgeInsets.zero, // sin espacio interno
            tapTargetSize:
                MaterialTapTargetSize.shrinkWrap, // sin la zona extra de toque
            backgroundColor: colors.primary,
            foregroundColor: isClearKey ? colors.error : colors.onPrimary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(label),
        ),
      ),
    );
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
      body: SafeArea(  // Evita que el contenido quede bajo el notch o la barra del sistema
        child: Column(
          //Put his children one below the other
          children: [
            Expanded( 
              flex: 3,
              child: Column(
                children: [
                  // El TextFiled ocupa todo el ancho por defecto
                  TextField(  // Para mostrar, no para escribir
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
                        _key('7'),
                        _key('8'),
                        _key('9'),
                        _key('C'),
                        _key('AC'),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _key('4'),
                        _key('5'),
                        _key('6'),
                        _key('+'),
                        _key('-'),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _key('1'),
                        _key('2'),
                        _key('3'),
                        _key('*'),
                        _key('/'),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _key('0'),
                        _key('.'),
                        _key('00'),
                        _key('='),
                        _key(''),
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
