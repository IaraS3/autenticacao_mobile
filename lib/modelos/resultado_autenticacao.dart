import 'modelos.dart';

//Diferenciar um erro esperado de uma falha técnica
enum TipoResultado {
  sucesso, validacao, credenciaisInvalidas, 
  bloqueados, senhaExpirada, erroInesperado
}

class ResultadoAutenticacao {
  final TipoResultado tipo; //categoria do retorno
  final String mensagem; //Texto apresentado na interface
  final Usuario? usuario; //Usuário retornado
  const ResultadoAutenticacao(this.tipo, this.mensagem, [this.usuario]);
  bool get sucesso => tipo == TipoResultado.sucesso;
}