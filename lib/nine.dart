/// Classe que representa um livro dentro da biblioteca virtual.
class Livro {
  final int id; // Identificador único do livro
  String titulo;
  String autor;
  int anoPublicacao;
  String genero;

  Livro({
    required this.id,
    required this.titulo,
    required this.autor,
    required this.anoPublicacao,
    required this.genero,
  });

  /// Retorna as informações do livro em formato de texto legível
  @override
  String toString() {
    return 'ID: $id | "$titulo" - $autor ($anoPublicacao) | Gênero: $genero';
  }
}

/// Classe que representa a Biblioteca Virtual
class BibliotecaVirtual {
  final List<Livro> _livros = []; // Lista privada de livros
  int _contadorId = 1; // Para gerar IDs automáticos

  /// Cadastra um novo livro na biblioteca
  void cadastrarLivro(String titulo, String autor, int ano, String genero) {
    final novoLivro = Livro(
      id: _contadorId,
      titulo: titulo,
      autor: autor,
      anoPublicacao: ano,
      genero: genero,
    );
    _livros.add(novoLivro);
    _contadorId++;
    print('📚 Livro "${titulo}" cadastrado com sucesso!');
  }

  /// Remove um livro pelo ID
  void removerLivro(int id) {
    final existe = _livros.any((livro) => livro.id == id);

    if (existe) {
      _livros.removeWhere((livro) => livro.id == id);
      print('❌ Livro com ID $id removido.');
    } else {
      print('⚠️ Nenhum livro encontrado com ID $id.');
    }
  }

  /// Lista todos os livros cadastrados
  void listarLivros() {
    if (_livros.isEmpty) {
      print('📭 Nenhum livro cadastrado na biblioteca.');
    } else {
      print('📖 Livros disponíveis na Biblioteca:\n');
      for (var livro in _livros) {
        print(livro.toString());
      }
    }
  }
}