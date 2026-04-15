import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: TelaDetalhes()));
}

class TelaDetalhes extends StatefulWidget {
  @override
  State<TelaDetalhes> createState() => _TelaDetalhesState();
}

class _TelaDetalhesState extends State<TelaDetalhes> {
  // Listas de dados
  final List<String> projetos = [
    "Campo Minado em Dart",
    "PI Grupo 2 Segundo Ano",
  ];
  final List<String> escolaridade = [
    "Técnico em Informática para Internet - IFC",
  ];
  final List<String> recomendacoes = [
    "Estudante dedicado e focado.",
    "Ótima lógica de programação.",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Meu Currículo"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () async {
              final dados = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TelaFormulario()),
              );

              if (dados != null) {
                setState(() {
                  if (dados['escolaridade'].isNotEmpty)
                    escolaridade.add(dados['escolaridade']);
                  if (dados['projeto'].isNotEmpty)
                    projetos.add(dados['projeto']);
                  if (dados['recomendacao'].isNotEmpty)
                    recomendacoes.add(dados['recomendacao']);
                });
              }
            },
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          Center(
            child: CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTL-JOnI-KwzEcivpGx8mNO-Mm-I16ydLiG6g&s",
              ),
            ),
          ),
          SizedBox(height: 15),
          Text(
            "Cezar Augusto Klein Bovi",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Divider(height: 40),

          // Menu de Botões
          _botaoMenu("Escolaridade", Icons.school, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => TelaListaSimples(
                  titulo: "Escolaridade",
                  itens: escolaridade,
                  icone: Icons.school,
                ),
              ),
            );
          }),
          _botaoMenu("Projetos", Icons.folder_open, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => TelaListaSimples(
                  titulo: "Projetos",
                  itens: projetos,
                  icone: Icons.code,
                ),
              ),
            );
          }),
          _botaoMenu("Recomendações", Icons.star, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => TelaListaSimples(
                  titulo: "Recomendações",
                  itens: recomendacoes,
                  icone: Icons.comment,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _botaoMenu(String texto, IconData icone, VoidCallback acao) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icone, color: Colors.blue),
        title: Text(
          texto,
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: acao,
      ),
    );
  }
}

// Tela de Lista com funcionalidade de excluir
class TelaListaSimples extends StatefulWidget {
  final String titulo;
  final List<String> itens;
  final IconData icone;

  TelaListaSimples({
    required this.titulo,
    required this.itens,
    required this.icone,
  });

  @override
  State<TelaListaSimples> createState() => _TelaListaSimplesState();
}

class _TelaListaSimplesState extends State<TelaListaSimples> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.titulo),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: widget.itens.isEmpty
            ? Text("Nenhum item cadastrado.")
            : ListView.builder(
                padding: EdgeInsets.all(15),
                itemCount: widget.itens.length,
                itemBuilder: (context, index) {
                  return Dismissible(
                    key: Key(widget.itens[index]),
                    onDismissed: (direction) => {
                      setState(() {
                        widget.itens.removeAt(index);
                      }),
                    },
                    child: ListTile(
                      leading: Icon(widget.icone, color: Colors.blue),
                      title: Text(widget.itens[index]),
                    ),
                  );
                },
              ),
      ),
    );
  }
}

class TelaFormulario extends StatelessWidget {
  final TextEditingController controllerEscolaridade = TextEditingController();
  final TextEditingController controllerProjeto = TextEditingController();
  final TextEditingController controllerRecomendacao = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Adicionar"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _campoTexto(controllerEscolaridade, "Escolaridade"),
            SizedBox(height: 15),
            _campoTexto(controllerProjeto, "Projeto"),
            SizedBox(height: 15),
            _campoTexto(controllerRecomendacao, "Recomendação"),
            SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: Size(200, 50)),
              onPressed: () {
                Navigator.pop(context, {
                  'escolaridade': controllerEscolaridade.text,
                  'projeto': controllerProjeto.text,
                  'recomendacao': controllerRecomendacao.text,
                });
              },
              child: Text("Salvar"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _campoTexto(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      textAlign: TextAlign.center,
      decoration: InputDecoration(
        labelText: label,
        alignLabelWithHint: true,
        border: OutlineInputBorder(),
      ),
    );
  }
}
