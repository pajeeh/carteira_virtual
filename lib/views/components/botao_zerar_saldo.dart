import 'package:flutter/material.dart';
import '../../controllers/carteira_controller.dart';

class BotaoZerarSaldo extends StatelessWidget {
  final CarteiraController controller;

  const BotaoZerarSaldo({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () {
        controller.zerarSaldo();
      },
      style: TextButton.styleFrom(
        foregroundColor: Colors.redAccent.withOpacity(0.8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      icon: const Icon(Icons.delete_sweep, size: 20),
      label: const Text(
        "Zerar Saldo e Histórico",
        style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.0),
      ),
    );
  }
}
