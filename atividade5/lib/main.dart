import 'package:flutter/material.dart';
import 'screens/projeto_list_screen.dart';

void main() {
  runApp(GerenciadorProjetosApp());
}

class GerenciadorProjetosApp extends StatelessWidget {
  @override
  
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gerenciador de Projetos',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ProjetoListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
