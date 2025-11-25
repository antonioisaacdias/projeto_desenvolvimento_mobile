import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../controllers/filme_controller.dart';
import '../models/filme.dart';
import 'form_filme_page.dart';
import 'detalhes_filme_page.dart';

class ListaFilmesPage extends StatefulWidget {
  const ListaFilmesPage({super.key});

  @override
  State<ListaFilmesPage> createState() => _ListaFilmesPageState();
}

class _ListaFilmesPageState extends State<ListaFilmesPage> {
  final _controller = FilmeController();
  late Future<List<Filme>> _futureFilmes;

  @override
  void initState() {
    super.initState();
    _recarregar();
  }

  void _recarregar() {
    setState(() {
      _futureFilmes = _controller.listar();
    });
  }

  void _mostrarEquipe() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Equipe'),
        content: const Text('Fulano\nCiclano\nBeltrano'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Ok'),
          ),
        ],
      ),
    );
  }

  void _abrirForm({Filme? filme}) async {
    final resultado = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => FormFilmePage(filme: filme),
      ),
    );
    if (resultado == true) {
      _recarregar();
    }
  }

  void _abrirOpcoes(Filme filme) {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('Exibir Dados'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetalhesFilmePage(filme: filme),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('Alterar'),
              onTap: () {
                Navigator.pop(context);
                _abrirForm(filme: filme);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Filmes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: _mostrarEquipe,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrirForm(),
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<Filme>>(
        future: _futureFilmes,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final filmes = snapshot.data!;
          if (filmes.isEmpty) {
            return const Center(child: Text('Nenhum filme cadastrado'));
          }
          return ListView.builder(
            itemCount: filmes.length,
            itemBuilder: (context, index) {
              final filme = filmes[index];
              return Dismissible(
                key: ValueKey(filme.id),
                direction: DismissDirection.startToEnd,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.only(left: 16),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (_) async {
                  await _controller.excluir(filme);
                  _recarregar();
                },
                child: ListTile(
                  onTap: () => _abrirOpcoes(filme),
                  leading: Image.network(
                    filme.urlImagem,
                    width: 50,
                    fit: BoxFit.cover,
                  ),
                  title: Text(filme.titulo),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${filme.genero} • ${filme.duracao} min'),
                      RatingBarIndicator(
                        rating: filme.pontuacao,
                        itemBuilder: (context, _) =>
                            const Icon(Icons.star, size: 16),
                        itemCount: 5,
                        itemSize: 16,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
