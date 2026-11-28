//Centralizador: disponibilizar as dependencias e classes dessa pasta
export 'package:path/path.dart' show join;
export 'package:sqflite/sqflite.dart';
export 'banco_local.dart'; // Classe desta camada
export 'repositorio_usuarios_local.dart'; // Classe desta camada

// Outras pastas e arquivos a serem compartilhados
export '../modelos/modelos.dart'; // Dependencias compartilhadas da modelo
export '../seguranca/seguranca.dart';