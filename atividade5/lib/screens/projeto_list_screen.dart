import 'package:flutter/material.dart';
import '../data/projeto_database.dart';
import '../models/projeto.dart';
import 'projeto_form_screen.dart';

class ProjetoListScreen extends StatefulWidget {
  @override
  _ProjetoListScreenState createState() => _ProjetoListScreenState();
}

class _ProjetoListScreenState extends State<ProjetoListScreen> {
  String? filtroStatus;
  List<Projeto> projetos = [];
  final statusList = ['Todos', 'Em andamento', 'Concluído'];

  @override
  void initState() {
    super.initState();
    _loadProjetos();
  }

  Future<void> _loadProjetos() async {
    final db = ProjetoDatabase.instance;
    final status =
        filtroStatus == null || filtroStatus == 'Todos' ? null : filtroStatus;
    final lista = await db.readAll(status: status);
    setState(() {
      projetos = lista;
    });
  }

  void _onFiltroChanged(String? value) {
    setState(() {
      filtroStatus = value;
    });
    _loadProjetos();
  }

  void _abrirForm([Projeto? projeto]) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProjetoFormScreen(projeto: projeto),
      ),
    );
    _loadProjetos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Projetos', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 57, 81, 177),
        elevation: 2,
      ),
      body: Container(
        color: Colors.indigo[50],
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Icon(Icons.filter_list, color: Colors.indigo),
                  SizedBox(width: 8),
                  Expanded(
                    child: DropdownButton<String>(
                      value: filtroStatus ?? 'Todos',
                      items: statusList
                          .map(
                              (s) => DropdownMenuItem(value: s, child: Text(s)))
                          .toList(),
                      onChanged: _onFiltroChanged,
                      isExpanded: true,
                      style: TextStyle(fontSize: 16, color: const Color.fromARGB(255, 170, 170, 176)),
                      dropdownColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: projetos.isEmpty
                  ? Center(
                      child: Text(
                        'Nenhum projeto encontrado',
                        style:
                            TextStyle(fontSize: 18, color: Colors.indigo[300]),
                      ),
                    )
                  : ListView.builder(
                      padding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      itemCount: projetos.length,
                      itemBuilder: (context, index) {
                        final projeto = projetos[index];
                        return Card(
                          elevation: 3,
                          margin: EdgeInsets.symmetric(vertical: 8),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          child: ListTile(
                            leading: Icon(
                              projeto.status == 'Concluído'
                                  ? Icons.check_circle
                                  : Icons.timelapse,
                              color: projeto.status == 'Concluído'
                                  ? Colors.green
                                  : Colors.orange,
                              size: 32,
                            ),
                            title: Text(
                              projeto.nome,
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 18),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 4),
                                Text(
                                  projeto.descricao,
                                  style: TextStyle(fontSize: 15),
                                ),
                                SizedBox(height: 6),
                                Row(
                                  children: [
                                    Icon(Icons.info_outline,
                                        size: 16, color: Colors.indigo[300]),
                                    SizedBox(width: 4),
                                    Text(
                                      'Status: ${projeto.status}',
                                      style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.indigo[700]),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            isThreeLine: true,
                            onTap: () => _abrirForm(projeto),
                            trailing: IconButton(
                              icon: Icon(Icons.delete, color: Colors.red[400]),
                              tooltip: 'Excluir',
                              onPressed: () async {
                                await ProjetoDatabase.instance
                                    .delete(projeto.id!);
                                _loadProjetos();
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 218, 220, 225),
        child: Icon(Icons.add, size: 28),
        tooltip: 'Novo projeto',
        onPressed: () => _abrirForm(),
      ),
    );
  }
}
