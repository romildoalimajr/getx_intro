import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final textController = TextEditingController();

  String definedValue = "";

  @override
  Widget build(BuildContext context) {
    print('Construiu');
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //valor
            Text("Valor definido.: $definedValue"),
            // campo
            TextField(controller: textController),
            // botão
            ElevatedButton(
              onPressed: () {
                String value = textController.text;

                setState(() {
                  definedValue = value;
                });
              },
              child: Text('Confirmar'),
            ),
          ],
        ),
      ),
    );
  }
}
