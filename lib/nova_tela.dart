import 'package:flutter/material.dart';

class NovaTela extends StatefulWidget {
  const NovaTela({super.key});

  @override
  State<NovaTela> createState() => _NovaTelaState();
}

class _NovaTelaState extends State<NovaTela> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('nova tela')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),
      body: Column(
        children: [
          Text('texto na tela'),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('voltar'),
          ),
        ],
      ),
    );
  }
}
