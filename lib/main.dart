import 'package:appteste/contador_tela.dart';
import 'package:appteste/lista_alunos.dart';
import 'package:appteste/nova_tela.dart';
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
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => MyHomePage(title: ''),
        '/novatela': (context) => NovaTela(),
        '/contador': (context) => ContadorTela(),
        '/lista': (context) => ListaAlunos(),
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('title'),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      drawer: Drawer(),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'TEXO AQUI',
                style: TextStyle(
                  fontSize: 50,
                  color: Colors.blue,
                  fontStyle: FontStyle.italic,
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/lista');
                },
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text('Botao'),
                ),
              ),
              Row(
                spacing: 20,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 50,
                    height: 100,
                    color: Colors.yellow,
                    child: Center(child: Text("DENTRO")),
                  ),
                  Container(width: 50, height: 100, color: Colors.green),
                  Container(width: 50, height: 100, color: Colors.red),

                  // Image.asset('images/pastor.jpg', height: 200, width: 200),
                ],
              ),
              SizedBox(
                width: 200,
                child: TextField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(width: 10),
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
