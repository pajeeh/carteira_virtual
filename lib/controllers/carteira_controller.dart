import 'package:flutter/material.dart';
import '../models/transacao.dart';
import '../repositories/sqlite_carteira_repository.dart';

class CarteiraController extends ChangeNotifier {
  final SqliteCarteiraRepository _repository;

  // Variáveis privadas (Encapsulamento)
  double _saldo = 0.0;
  List<Transacao> _historico =
      []; // Tirei o 'final' para podermos carregar a lista do banco

  // Getters públicos para leitura
  double get saldo => _saldo;
  List<Transacao> get historico => List.unmodifiable(_historico);

  CarteiraController(this._repository) {
    _inicializarCarteira();
  }

  Future<void> _inicializarCarteira() async {
    // 1. Lê o saldo (a soma matemática do banco)
    _saldo = await _repository.lerSaldo();

    // 2. Carrega todo o histórico de contratos salvos no HD
    _historico = await _repository.lerHistorico();

    notifyListeners(); // Avisa a View para atualizar a tela
  }

  Future<void> receberPagamento(Transacao transacao) async {
    // 1. Atualiza a memória visual na hora
    _saldo += transacao.valor;
    _historico.insert(0, transacao);

    // 2. Grava a transação real no SQLite (Isso substitui o antigo salvarSaldo)
    await _repository.adicionarTransacao(transacao);

    notifyListeners(); // Avisa a View para desenhar
  }

  Future<void> zerarSaldo() async {
    // Transformei em Future para o async do banco
    // 1. Limpa a tela
    _saldo = 0.0;
    _historico.clear();

    // 2. Executa o comando "DELETE FROM" no SQLite
    await _repository.zerarBanco();

    notifyListeners();
  }
}
