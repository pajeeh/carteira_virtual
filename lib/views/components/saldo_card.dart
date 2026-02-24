import 'package:carteira_virtual/utils/formatadores.dart';
import 'package:flutter/material.dart';

class SaldoCard extends StatelessWidget {
  final double saldo;

  const SaldoCard({super.key, required this.saldo});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        // Fundo em gradiente moderno
        gradient: const LinearGradient(
          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.account_balance_wallet,
                  color: Colors.grey[400], size: 20),
              const SizedBox(width: 10),
              const Text(
                "SALDO DISPONÍVEL",
                style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            Formatadores.valorReal(saldo),
            style: const TextStyle(
              fontSize: 56, // Tamanho imponente
              fontWeight: FontWeight.w800,
              color: Color(0xFF10B981), // Verde Esmeralda
              shadows: [
                Shadow(
                    color: Color(0xFF10B981), blurRadius: 15), // Efeito "Neon"
              ],
            ),
          ),
        ],
      ),
    );
  }
}
