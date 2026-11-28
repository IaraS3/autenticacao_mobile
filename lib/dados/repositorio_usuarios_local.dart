import 'dados.dart'; // Centraliza as dependencias.

//Acesso a dados: SQL fica aqui, nunca nas telas
class RepositorioUsuariosLocal {
  final BancoLocal banco;
  RepositorioUsuariosLocal(this.banco);

  // Cadastra os usuários iniciais
  Future<Usuario> cadastrar(String nome, String email, DadosSenha async) {
    
  }
}