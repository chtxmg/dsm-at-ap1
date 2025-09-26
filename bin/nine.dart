import 'dart:io';
import 'package:nine/nine.dart';

void main() {
  final biblioteca = BibliotecaVirtual();

  while (true) {
    print("\n===== 📚 Biblioteca Virtual =====");
    print("1. Cadastrar Livro");
    print("2. Remover Livro");
    print("3. Listar Livros");
    print("0. Sair");
    stdout.write("Escolha uma opção: ");
    final opcao = stdin.readLineSync();

    switch (opcao) {
      case "1":
        _cadastrarLivro(biblioteca);
        break;
      case "2":
        _removerLivro(biblioteca);
        break;
      case "3":
        biblioteca.listarLivros();
        break;
      case "0":
        print("👋 Encerrando o programa. Até mais!");
        return;
      default:
        print("⚠️ Opção inválida, tente novamente.");
    }
  }
}

void _cadastrarLivro(BibliotecaVirtual biblioteca) {
  stdout.write("Digite o título do livro: ");
  final titulo = stdin.readLineSync() ?? "";

  stdout.write("Digite o autor do livro: ");
  final autor = stdin.readLineSync() ?? "";

  stdout.write("Digite o ano de publicação: ");
  final anoStr = stdin.readLineSync();
  final ano = int.tryParse(anoStr ?? "");
  if (ano == null) {
    print("⚠️ Ano inválido. Cadastro cancelado.");
    return;
  }

  stdout.write("Digite o gênero do livro: ");
  final genero = stdin.readLineSync() ?? "";

  biblioteca.cadastrarLivro(titulo, autor, ano, genero);
}

void _removerLivro(BibliotecaVirtual biblioteca) {
  stdout.write("Digite o ID do livro a ser removido: ");
  final idStr = stdin.readLineSync();
  final id = int.tryParse(idStr ?? "");
  if (id == null) {
    print("⚠️ ID inválido. Digite apenas números.");
    return;
  }

  biblioteca.removerLivro(id);
}