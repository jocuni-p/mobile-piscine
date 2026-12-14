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
      title: 'Mod-0 ex00',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        // Center its content on both axis
        child: Column(
          //Put his children one below the other
          mainAxisAlignment: .center, // mainAxis is vertical
          children: [
            const Text('A simple text'),
            ElevatedButton(
              onPressed: () {
                debugPrint('Button pressed');
              },
              child: const Text('Click me'),
            ),
          ],
        ),
      ),
    );
  }
}
