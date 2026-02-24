import 'package:carteira_virtual/utils/formatadores.dart';
import 'package:flutter/material.dart';
import '../../controllers/carteira_controller.dart';
import '../../models/transacao.dart';

class BotaoSimulacao extends StatelessWidget {
  final CarteiraController controller;
  final double valor; // Adiciona a variável como parâmetro

  const BotaoSimulacao({
    super.key,
    required this.controller,
    required this.valor, // Torna o parâmetro obrigatório
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF3B82F6),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 5,
        ),
        onPressed: () {
          controller.receberPagamento(Transacao(
              servico: "Padaria Pão de Ouro",
              valor: valor, // Usa o valor passado como parâmetro
              data: DateTime.now()));
        },
        icon: const Icon(Icons.publish),
        label: Text(
            "SIMULAR ENTREGA (${Formatadores.valorReal(valor)})", // Exibe o valor formatado
            style: const TextStyle(
                fontWeight: FontWeight.bold, letterSpacing: 1.1)),
      ),
    );
  }
}
