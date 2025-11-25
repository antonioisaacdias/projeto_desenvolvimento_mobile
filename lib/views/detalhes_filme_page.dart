import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../models/filme.dart';

class DetalhesFilmePage extends StatelessWidget {
  final Filme filme;
  const DetalhesFilmePage({super.key, required this.filme});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalhes')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                filme.urlImagem,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    filme.titulo,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                const SizedBox(width: 8),
                RatingBarIndicator(
                  rating: filme.pontuacao,
                  itemBuilder: (context, _) =>
                      const Icon(Icons.star),
                  itemCount: 5,
                  itemSize: 20,
                ),
                const SizedBox(width: 8),
                Text(filme.ano.toString()),
              ],
            ),
            const SizedBox(height: 8),
            Text('${filme.genero} • ${filme.duracao} min • ${filme.faixaEtaria}'),
            const SizedBox(height: 16),
            Text(filme.descricao),
          ],
        ),
      ),
    );
  }
}
