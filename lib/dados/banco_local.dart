import 'dados.dart'; //Centraliza as dependencias

class BancoLocal {

  BancoLocal._(); //Construtor Privado

  static final BancoLocal instancia = BancoLocal._(); //Instancia única do BD
  Database? _banco; // Guarda a conexão com o 

  Future<Database> obterBanco () async{

    //Retorna o banco existente, caso o BD esteja aberto.
    if (_banco != null && _banco! .isOpen) {
      return _banco!;
    }

    //Localizar a pasta e o BD (nome).
    final pasta = await getDatabasesPath(); //Localizando o BD
    final arquivo = join (pasta, 'autenticacao_local.bd');

    _banco = await openDatabase(
      arquivo, //caminho completo do  BD
      version: 1, // Primeira versão do BD.

      //eXECUTADO SOMENTE QUANDO O bd É CRIADO PELA PRIMEIRA VEZ.
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE usuarios(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nome TEXT BOT NULL,
            email TEXT NOT NULL UNIQUE,
            senha_hash TEXT NOT NULL,
            senha_salt TEXT NOT NULL,
            senha_interacoes INTEGER NOT NULL,
            senha_alterada_em INTERGER NOT NULL DEFAULT 0,
            tentativas_invalidas INTEGER NOT NULL DEFAULT 0,
            bloqueado_ate TEXT,
            codigo_recuperacao_hash TEXT,
            codigo_expira_em TEXT
          )
        ''');
      }
      );
    return _banco!; //Retorna a conexão com o SQLite
  }
}