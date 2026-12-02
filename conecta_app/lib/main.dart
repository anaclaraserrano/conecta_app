// Projeto conecta_app com internet

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart'
    as http; //as => importa envia requisição http para o arquivo http

void main() => runApp(const ConectaApp());
Future<List<dynamic>> buscarPosts() async {
  final uri = Uri.parse('https://jsonplaceholder.typicode.com/posts');
  final resposta = await http.get(uri).timeout(const Duration(seconds: 12));

  //200
  if (resposta.statusCode != 200) {
    // a execução será percebida pelo FutureBuilder como erro
    throw Exception('Falha na requisição HTTP (${resposta.statusCode})');
  }
  // a resposta.body contém json, o jsonDecode transforma em dados DART (lista)
  return jsonDecode(resposta.body) as List<dynamic>;
}

class ConectaApp extends StatelessWidget {
  const ConectaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ConectaApp',
      theme: ThemeData(
        colorSchemeSeed: const Color.fromARGB(255, 33, 54, 241),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

// Tela inicial da aplicação: Nesta versão não há mudança de estado durante o uso.
class HomePage extends StatefulWidget {
  const HomePage({super.key}); // encaminha para a chave da classe base

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<dynamic>> posts;
  @override
  void initState() {
    super.initState(); // mantém a inicialização da classe
    posts = buscarPosts(); // inicia a consulta ao abrir a tela
    // faz a requisição quando o usuario toca no icone atulizar
    // o estado do flutter deve ser reconstruido.
  }

  void atualizarPosts() => setState(() => posts = buscarPosts());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ConectaApp'),
        actions: [
          IconButton(
            onPressed: atualizarPosts,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder<List<dynamic>>(
        future: posts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // se estiver sem internet
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Não foi possível carregar as publicações'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: atualizarPosts,
                    child: const Text('Tentar novamente'),
                  ),
                ], // ocupa o espaço necessario
              ),
            );
          }

          // snapshot.data contém o resultado da consulta quando disponível
          final lista =
              snapshot.data ??
              []; // utiliza uma lista vazia quando o valor for nulo.
          if (lista.isEmpty) {
            return const Center(child: Text('Nenhuma publicação encontrada'));
          }

          // Criando itens sobre demanda. (Usado geralmente para listas longas)
          //ListView percorre a lista
          return ListView.builder(
            itemCount: lista.length,
            itemBuilder: (context, index) {
              final post = lista[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: CircleAvatar(child: Text('${post['id']}')),
                  title: Text('${post['body']}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
