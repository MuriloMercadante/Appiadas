import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// Stateless são widgets que não mudam, colocamos as infos do app
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Appiadas', home: AppiadasHome());
  }
}
class Piada{
  final String pergunta;
  final String resposta;

  Piada({required this.pergunta, required this.resposta});
//construtor

}

class AppiadasHome extends StatefulWidget {
  const AppiadasHome({super.key});


  @override
  State<AppiadasHome> createState() => _AppiadasScreenState();
}

// Aqui colocamos toda a estrutura do app
class _AppiadasScreenState extends State<AppiadasHome> {

  final List<Piada>_piadas = [
    Piada(
      pergunta:"Porque o programador levou o computador ao médico",
      resposta: "Porque ele ta com bug",
    ),
    Piada(
      pergunta: "Por que a plantinha não foi atendida no hospital?",
      resposta: "Porque só tinha médico de plantã",
    ),
    Piada(
      pergunta: "O que um álcool disse para outro álcool?",
      resposta: "Etanois!",
    ),
    Piada(
      pergunta: "O que o tubarão disse quando comeu o peixe-palhaço?",
      resposta: "Que gosto engraçado!",
    ),

    
  ];
  
  Piada _piadaSelecionada = Piada(pergunta: "aqui tera uma piada", resposta: "");

  void trocarPiada(){
    setState(() {
       var i = Random().nextInt(_piadas.length);
      _piadaSelecionada = _piadas[i];
    });
   
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appBar: AppBar(title: Text("Appiadas")),
      //Declaramos um container para agrupar os elementos
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/background_joker.png"),
            fit: BoxFit.cover,
          ),
        ),
        // Aqui definimos o primeiro "filho" no container (Para ficar um elemento abaixo do outro)
        child: Column(
          //O mainAxisAligment centraliza o elemento verticalmente no container
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              _piadaSelecionada.pergunta,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
              ),
            ),
            SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                ),
                onPressed: trocarPiada,
                child: Text("nova piada."),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


