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
        // Aqui los estilos generales
        colorScheme: .fromSeed(
          dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
          seedColor: const Color.fromARGB(255, 2, 16, 210),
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
  // Aqui la logica

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Text(widget.title),
      ),
      body: Center(
        // Center its content
        child: Column(
          //Put his children one below the other
          //mainAxisAlignment: .center, // mainAxis is vertical
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            TextField(
              textAlign: TextAlign.right,
            ), 
            TextField(
              textAlign: TextAlign.right
            )],
        ),
      ),
    );
  }
}
