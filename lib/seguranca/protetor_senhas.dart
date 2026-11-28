import 'seguranca.dart'; //Centraliza as dependencias

class DadosSenha {
  final String hash; //Resultado da derivação, não é a senha
  final String salt; //Valor aleatório individual.
  final int iteracoes; //Numero de tentativas utilizados.
  const DadosSenha(this.hash, this.salt, this.iteracoes);
}