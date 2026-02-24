import 'dart:io';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import '../models/transacao.dart';
import 'carteira_repository.dart';

class SqliteCarteiraRepository implements ICarteiraRepository {
  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    // Inicializa o motor FFI do C++ para o Windows
    sqfliteFfiInit();
    var databaseFactory = databaseFactoryFfi;

    // Vai criar o ficheiro na mesma pasta do projeto, mas pode mudar para onde quiser (ex: D:\DevStorage)
    final dbPath = await databaseFactory.getDatabasesPath();
    final path = join(dbPath, 'pajeeh_os.db');

    return await databaseFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) async {
          // Cria a tabela de transações assim que a base de dados nasce
          await db.execute('''
            CREATE TABLE transacoes (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              servico TEXT,
              valor REAL,
              data TEXT
            )
          ''');
        },
      ),
    );
  }

  @override
  Future<double> lerSaldo() async {
    final db = await database;
    // O SQLite calcula a soma do seu dinheiro de forma instantânea
    final result =
        await db.rawQuery('SELECT SUM(valor) as total FROM transacoes');
    if (result.first['total'] != null) {
      return result.first['total'] as double;
    }
    return 0.0;
  }

  @override
  Future<void> salvarSaldo(double saldo) async {
    // Numa base de dados real, o saldo é a soma das transações, logo não gravamos o saldo solto.
    // Vamos usar os métodos abaixo para as transações.
  }

  // Grava o contrato recebido no disco
  Future<void> adicionarTransacao(Transacao transacao) async {
    final db = await database;
    await db.insert('transacoes', {
      'servico': transacao.servico,
      'valor': transacao.valor,
      'data': transacao.data.toIso8601String(),
    });
  }

  // Lê todas as transações para mostrar no ecrã
  Future<List<Transacao>> lerHistorico() async {
    final db = await database;
    final List<Map<String, dynamic>> maps =
        await db.query('transacoes', orderBy: 'id DESC');

    return List.generate(maps.length, (i) {
      return Transacao(
        servico: maps[i]['servico'],
        valor: maps[i]['valor'],
        data: DateTime.parse(maps[i]['data']),
      );
    });
  }

  // Função para o botão de apagar
  Future<void> zerarBanco() async {
    final db = await database;
    await db.execute('DELETE FROM transacoes');
  }
}
