import 'package:carteira_virtual/utils/formatadores.dart';
import 'package:flutter/material.dart';
import '../../models/transacao.dart';

class HistoricoLista extends StatelessWidget {
  final List<Transacao> historico;

  const HistoricoLista({super.key, required this.historico});

  @override
  Widget build(BuildContext context) {
    if (historico.isEmpty) {
      return const Center(
        child: Text("Nenhum contrato finalizado ainda.",
            style: TextStyle(color: Colors.white24)),
      );
    }

    return ListView.builder(
      itemCount: historico.length,
      itemBuilder: (context, index) {
        final t = historico[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.03)),
          ),
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1), shape: BoxShape.circle),
              child: const Icon(Icons.code, color: Color(0xFF10B981)),
            ),
            title: Text(t.servico,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.w600)),
            subtitle: Text(
                "Entregue em: ${t.data.day}/${t.data.month}/${t.data.year}",
                style: const TextStyle(color: Colors.white38)),
            trailing: Text("+ ${Formatadores.valorReal(t.valor)}",
                style: const TextStyle(
                    color: Color(0xFF10B981),
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
          ),
        );
      },
    );
  }
}
