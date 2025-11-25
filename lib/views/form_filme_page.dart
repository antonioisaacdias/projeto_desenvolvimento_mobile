import 'package:flutter/material.dart';
import 'package:smooth_star_rating_null_safety/smooth_star_rating_null_safety.dart';
import '../controllers/filme_controller.dart';
import '../models/filme.dart';

class FormFilmePage extends StatefulWidget {
  final Filme? filme;
  const FormFilmePage({super.key, this.filme});

  @override
  State<FormFilmePage> createState() => _FormFilmePageState();
}

class _FormFilmePageState extends State<FormFilmePage> {
  final _formKey = GlobalKey<FormState>();
  final _controller = FilmeController();

  final _urlCtrl = TextEditingController();
  final _tituloCtrl = TextEditingController();
  final _generoCtrl = TextEditingController();
  final _duracaoCtrl = TextEditingController();
  final _descricaoCtrl = TextEditingController();
  final _anoCtrl = TextEditingController();
  String _faixaEtaria = 'Livre';
  double _nota = 0;

  @override
  void initState() {
    super.initState();
    final filme = widget.filme;
    if (filme != null) {
      _urlCtrl.text = filme.urlImagem;
      _tituloCtrl.text = filme.titulo;
      _generoCtrl.text = filme.genero;
      _duracaoCtrl.text = filme.duracao.toString();
      _descricaoCtrl.text = filme.descricao;
      _anoCtrl.text = filme.ano.toString();
      _faixaEtaria = filme.faixaEtaria;
      _nota = filme.pontuacao;
    }
  }

  @override
  void dispose() {
    _urlCtrl.dispose();
    _tituloCtrl.dispose();
    _generoCtrl.dispose();
    _duracaoCtrl.dispose();
    _descricaoCtrl.dispose();
    _anoCtrl.dispose();
    super.dispose();
  }

  Future<void> _salvar() async {
    if (!_formKey.currentState!.validate()) return;

    final filme = Filme(
      id: widget.filme?.id,
      urlImagem: _urlCtrl.text.trim(),
      titulo: _tituloCtrl.text.trim(),
      genero: _generoCtrl.text.trim(),
      faixaEtaria: _faixaEtaria,
      duracao: int.parse(_duracaoCtrl.text),
      pontuacao: _nota,
      descricao: _descricaoCtrl.text.trim(),
      ano: int.parse(_anoCtrl.text),
    );

    await _controller.salvar(filme);
    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  String? _validaObrigatorio(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Campo obrigatório';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final editando = widget.filme != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(editando ? 'Alterar Filme' : 'Cadastrar Filme'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _urlCtrl,
                decoration: const InputDecoration(labelText: 'URL Imagem'),
                validator: _validaObrigatorio,
              ),
              TextFormField(
                controller: _tituloCtrl,
                decoration: const InputDecoration(labelText: 'Título'),
                validator: _validaObrigatorio,
              ),
              TextFormField(
                controller: _generoCtrl,
                decoration: const InputDecoration(labelText: 'Gênero'),
                validator: _validaObrigatorio,
              ),
              DropdownButtonFormField<String>(
                value: _faixaEtaria,
                items: const [
                  'Livre', '10', '12', '14', '16', '18',
                ].map((e) =>
                    DropdownMenuItem(value: e, child: Text(e))).toList(),
                decoration: const InputDecoration(labelText: 'Faixa Etária'),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _faixaEtaria = value);
                  }
                },
              ),
              TextFormField(
                controller: _duracaoCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Duração (min)'),
                validator: _validaObrigatorio,
              ),
              TextFormField(
                controller: _anoCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Ano'),
                validator: _validaObrigatorio,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Text('Nota:'),
                  const SizedBox(width: 8),
                  SmoothStarRating(
                    allowHalfRating: true,
                    starCount: 5,
                    rating: _nota,
                    onRatingChanged: (v) {   // <- corrigido
                      setState(() => _nota = v);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descricaoCtrl,
                decoration: const InputDecoration(labelText: 'Descrição'),
                maxLines: 4,
                validator: _validaObrigatorio,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _salvar,
                icon: const Icon(Icons.save),
                label: const Text('Salvar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
