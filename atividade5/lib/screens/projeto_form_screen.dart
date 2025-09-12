import 'package:flutter/material.dart';
import '../models/projeto.dart';
import '../data/projeto_database.dart';

class ProjetoFormScreen extends StatefulWidget {
  final Projeto? projeto;
  ProjetoFormScreen({this.projeto});

  @override
  _ProjetoFormScreenState createState() => _ProjetoFormScreenState();
}

class _ProjetoFormScreenState extends State<ProjetoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late String nome;
  late String descricao;
  String status = 'Em andamento';
  final statusList = ['Em andamento', 'Concluído'];

  @override
  void initState() {
    super.initState();
    nome = widget.projeto?.nome ?? '';
    descricao = widget.projeto?.descricao ?? '';
    status = widget.projeto?.status ?? 'Em andamento';
  }

  void _salvar() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final projeto = Projeto(
        id: widget.projeto?.id,
        nome: nome,
        descricao: descricao,
        status: status,
      );
      if (widget.projeto == null) {
        await ProjetoDatabase.instance.create(projeto);
      } else {
        await ProjetoDatabase.instance.update(projeto);
      }
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.projeto == null ? 'Novo Projeto' : 'Editar Projeto',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigo,
        elevation: 2,
      ),
      body: Container(
        color: Colors.indigo[50],
        child: Center(
          child: SingleChildScrollView(
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              margin: EdgeInsets.symmetric(horizontal: 8, vertical: 24),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        initialValue: nome,
                        decoration: InputDecoration(
                          labelText: 'Nome',
                          prefixIcon: Icon(Icons.title, color: Colors.indigo),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        validator: (value) => value == null || value.isEmpty
                            ? 'Informe o nome'
                            : null,
                        onSaved: (value) => nome = value!,
                      ),
                      SizedBox(height: 18),
                      TextFormField(
                        initialValue: descricao,
                        decoration: InputDecoration(
                          labelText: 'Descrição',
                          prefixIcon:
                              Icon(Icons.description, color: Colors.indigo),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        validator: (value) => value == null || value.isEmpty
                            ? 'Informe a descrição'
                            : null,
                        onSaved: (value) => descricao = value!,
                        maxLines: 2,
                      ),
                      SizedBox(height: 18),
                      DropdownButtonFormField<String>(
                        value: status,
                        decoration: InputDecoration(
                          labelText: 'Status',
                          prefixIcon: Icon(Icons.flag, color: Colors.indigo),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        items: statusList
                            .map((s) =>
                                DropdownMenuItem(value: s, child: Text(s)))
                            .toList(),
                        onChanged: (value) => setState(() => status = value!),
                      ),
                      SizedBox(height: 28),
                      ElevatedButton.icon(
                        icon: Icon(Icons.save, color: const Color.fromARGB(255, 43, 40, 40)),
                        label: Text('Salvar', style: TextStyle(fontSize: 18)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 239, 240, 244),
                          padding: EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: _salvar,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
