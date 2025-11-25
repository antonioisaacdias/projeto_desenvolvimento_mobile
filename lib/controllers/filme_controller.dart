import '../data/filme_dao.dart';
import '../models/filme.dart';

class FilmeController {
  final _dao = FilmeDao();

  Future<List<Filme>> listar() => _dao.listarTodos();
  Future<void> salvar(Filme filme) async {
    if (filme.id == null) {
      await _dao.inserir(filme);
    } else {
      await _dao.atualizar(filme);
    }
  }

  Future<void> excluir(Filme filme) async {
    if (filme.id != null) {
      await _dao.deletar(filme.id!);
    }
  }
}
