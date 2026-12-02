import 'dados.dart'; // Centraliza as dependências.

// Acesso a dados: SQL fica aqui, nunca nas telas.
class RepositorioUsuariosLocal {
  final BancoLocal banco;
  RepositorioUsuariosLocal(this.banco);

  // Cadastrar os usuários iniciais
  Future<Usuario> cadastrar(String nome, String email, DadosSenha senha) async {
    final db = await banco.obterBanco();
    final id = await db.insert('usuarios', {
      'nome': nome, 'email': email, 'senha_hash': senha.hash,
      'senha_salt': senha.salt, 'senha_iteracoes': senha.iteracoes,
      'senha_alterado_em': DateTime.now().toUtc().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.abort);

    return Usuario(id: id, nome: nome, email: email);
  }

  // Consulta pelo e-mail usando um parâmetro SQL.
  Future<Map<String, Object?>?> buscarPorEmail(String email) async {
    final db = await banco.obterBanco();
    final lista = await db.query('usuarios', where: 'email = ?', whereArgs: [email], limit: 1);

    if (lista.isEmpty) {
      return null; // Nenhum usuário encontrado.
    }
    return lista.first; // Retorna o primeiro usuário encontrado.
  }

  // Atualiza somente os campos recebidos para um usuário (ID) informado.
  Future<void> atualizarCampos(int id, Map<String, Object?> campos) async {
    final db = await banco.obterBanco();
    final total = await db.update('usuarios', campos, where: 'id = ?', whereArgs: [id]);
    if (total != 1) {
      throw StateError('Conta não encontrada!!!');
    }
  }

   // Grava o novo hash e invalida o código de recuperação.
    Future<void> atualizarSenha(int id, DadosSenha dados) => atualizarCampos(id, {
      'senha_hash' : dados.hash, 'senha_salt': dados.salt,
      'senha_iteracoes': dados.iteracoes,
      'senha_alterada_em': DateTime.now().toUtc().toIso8601String(),
      'tentativas_invalidas': 0, 'bloqueado_ate': null,
      'codigo_recuperacao_hash': null,'codigo_expira_em': null,
    });

    // Persiste as tentantivas e o prazo de bloqueio
    Future<void> registrarFalha(int id, int tentantivas, DateTime? bloqueio) => atualizarCampos(id, {
      'tentativas_invalidas': tentantivas,
      'bloqueado_ate': bloqueio?.toUtc().toIso8601String(),
    });

    // Zera as tentativas e remove o bloqueio.
    Future<void> limpasFalhas(int id) => atualizarCampos(id,{
      'tentativas_invalidas': 0, 'bloqueado_ate': null,
    });
}
 