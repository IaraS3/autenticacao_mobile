import 'servicos.dart'; //Centraliza as dependencias

//Regra de negócio do login: Não depende do frontEnd (Widgets).
class ServicoAutenticacao {
  final RepositorioUsuariosLocal repositorio;
  //final Protetor de senhas; //A desenvolver

  static const int maximoFalhas = 3; //Limite de tentativas.
  static const Duration duracaoBloqueio = Duration(minutes: 1); //Tempo de bloqueio.
  static const Duration validadeSenha = Duration(days: 1); //Tempo de expiração do código de recuperação.
  static const Duration validadeCodigo = Duration(minutes: 5); //Tempo de expiração do código de recuperação.

  // Verifica se o formato do e-mail é válido.
  bool _emailValido(String email) {
    return RegExp(  r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)+$").hasMatch(email);
  }

  //Remove espaços das extremidades e converte para minúsculas.
  String _normalizar(String email) {
    return email.trim().toLowerCase();
  }

  bool _senhaForte(String senha) {

    //Verifica se a senha atende as regras de segurança.
    if (senha.length < 12) {
      return false; // Mínimo de 12 caracteres.
    }
    if (!RegExp(r'[A-Za-z]').hasMatch(senha)) {
      return false; // Pelo menos uma letra maiúscula.
    }
    if (!RegExp(r'[0-9]').hasMatch(senha)) {
      return false; // Pelo menos um dígito.
    }
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(senha)) {
      return false; // Pelo menos um caractere especial.
    }
    return true;
  }

  DadosSenha _dados(Map<String, Object?> registro) => DadosSenha(
    registro['senha_hash'] as String,
    registro['senha_salt'] as String,
    registro['senha_iteracoes'] as int,
  );

}