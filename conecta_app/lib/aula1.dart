//projeto conecta_app
import 'package:flutter/material.dart';

void main() => runApp(const ConectaApp());

class ConectaApp extends StatelessWidget {
  const ConectaApp({super.key});

  @override
  Widget build(BuildContext context) {
    //
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ConectaApp',
      theme: ThemeData(colorSchemeSeed: Colors.deepOrange, useMaterial3: true),
      home: const HomePage(),
    );
  }
}

//Tela inicial da aplicação: Nesta versão não há mudança de estado durante o uso.

class HomePage extends StatelessWidget {
  const HomePage({super.key}); //encaminha para a chave da classe base
  //List é uma coleção ordenada;
  //Map associa as chaves e seus valores;
  //String define o tipo das chaves;
  //dynamic permite tipos de valores;
  //final impede a atribuição de uma nova lista
  //posts conteudo postado na api
  final List<Map<String, dynamic>> posts = const [
    {
      'id': 1,
      'title': 'Primeira publicação',
      'body': 'Conteúdo local da aula1.',
    },
    {
      'id': 2,
      'title': 'Aprendendo Flutter',
      'body': 'Em breve, estes dados virão da internet',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ConectaApp')),
      body: ListView.builder(
        itemCount: posts.length,
        //indica a posição inicial começando no zero
        itemBuilder: (context, index) {
          final post = posts[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(child: Text('${post['id']}')),
              title: Text('${post['title']}'),
              subtitle: Text('${post['body']}'),
            ),
          );
        },
      ),
    );
  }
}
