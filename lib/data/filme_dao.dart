import 'db_helper.dart';
import '../models/filme.dart';

class FilmeDao {
  Future<int> inserir(Filme filme) async {
    final db = await DBHelper().db;
    return await db.insert('filmes', filme.toMap());
  }

  Future<int> atualizar(Filme filme) async {
    final db = await DBHelper().db;
    return await db.update(
      'filmes',
      filme.toMap(),
      where: 'id = ?',
      whereArgs: [filme.id],
    );
  }

  Future<int> deletar(int id) async {
    final db = await DBHelper().db;
    return await db.delete(
      'filmes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<Filme>> listarTodos() async {
    final db = await DBHelper().db;
    final result = await db.query('filmes', orderBy: 'titulo');
    return result.map((e) => Filme.fromMap(e)).toList();
  }
}
