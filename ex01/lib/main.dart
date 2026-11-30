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
      title: 'Mod-0 ex01',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(),
    );
  }
}

// A StatefulWidget is presented in two classes
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool _isHelloWorld = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        // Center its content
        child: Column(
          //Put his children one below the other
          mainAxisAlignment: .center, // mainAxis is vertical
          children: [
            Text(_isHelloWorld ? 'Hello World!' : 'A simple text'),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _isHelloWorld = !_isHelloWorld;
                });
              },
              child: const Text('Click me'),
            ),
          ],
        ),
      ),
    );
  }
}
