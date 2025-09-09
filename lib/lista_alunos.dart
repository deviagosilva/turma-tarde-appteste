import 'package:appteste/aluno.dart';
import 'package:flutter/material.dart';

class ListaAlunos extends StatefulWidget {
  const ListaAlunos({super.key});

  @override
  State<ListaAlunos> createState() => _ListaAlunosState();
}

class _ListaAlunosState extends State<ListaAlunos> {
  List<Aluno> listaAlunos = [];

  @override
  void initState() {
    super.initState();
    listaAlunos.add(Aluno('nome1', 'turma1'));
    listaAlunos.add(Aluno('nome2', 'turma2'));
    listaAlunos.add(Aluno('nome3', 'turma3'));
    listaAlunos.add(Aluno('nome4', 'turma4'));
    listaAlunos.add(Aluno('nome5', 'turma5'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: listaAlunos.length,
        itemBuilder: (context, int index) => Card(
          child: ListTile(
            leading: Icon(Icons.edit),
            title: Text(listaAlunos[index].nome),
            subtitle: Text(listaAlunos[index].turma),
            trailing: Icon(Icons.delete),
          ),
        ),
      ),
    );
  }
}
