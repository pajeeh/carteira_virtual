import 'dart:io';
import 'package:flutter/foundation.dart'; // Importante para usar o kIsWeb

abstract class ICarteiraRepository {
  Future<double> lerSaldo();
  Future<void> salvarSaldo(double saldo);
}

class ArquivoCarteiraRepository implements ICarteiraRepository {
  final String _caminho = 'D:/DevStorage/saldo_carteira.txt';

  @override
  Future<double> lerSaldo() async {
    // Se estiver na Web, não tenta ler o arquivo do HD
    if (kIsWeb) {
      if (kDebugMode) {
        print(
            "[WEB] Leitura de disco bloqueada pelo navegador. Simulando saldo 0.0");
      }
      return 0.0;
    }

    try {
      final arquivo = File(_caminho);
      if (await arquivo.exists()) {
        String conteudo = await arquivo.readAsString();
        return double.parse(conteudo);
      }
    } catch (e) {
      if (kDebugMode) {
        print("Erro ao ler saldo: $e");
      }
    }
    return 0.0;
  }

  @override
  Future<void> salvarSaldo(double saldo) async {
    // Se estiver na Web, aborta o salvamento no HD para não dar erro
    if (kIsWeb) {
      if (kDebugMode) {
        print("[WEB] Salvamento no HD ignorado por segurança do navegador.");
      }
      return;
    }

    final arquivo = File(_caminho);
    if (!await arquivo.parent.exists()) {
      await arquivo.parent.create(recursive: true);
    }
    await arquivo.writeAsString(saldo.toString());
  }
}
