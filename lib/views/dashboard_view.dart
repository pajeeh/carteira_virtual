import 'package:carteira_virtual/views/components/botao_zerar_saldo.dart';
import 'package:flutter/material.dart';
import '../controllers/carteira_controller.dart';
import 'components/saldo_card.dart';
import 'components/historico_lista.dart';
import 'components/botao_simulacao.dart';

class DashboardView extends StatelessWidget {
  final CarteiraController controller;

  const DashboardView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: _buildAppBar(),
      body: ListenableBuilder(
          listenable: controller,
          builder: (context, child) {
            return Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 40.0, vertical: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. O Cartão de Saldo Magnífico
                  SaldoCard(saldo: controller.saldo),
                  const SizedBox(height: 40),

                  // 2. O Cabeçalho da Lista (Título de um lado, Botão Zerar do outro)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "ÚLTIMOS CONTRATOS",
                        style: TextStyle(
                            color: Colors.white54,
                            fontSize: 14,
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.bold),
                      ),
                      BotaoZerarSaldo(controller: controller),
                    ],
                  ),
                  const Divider(color: Colors.white10, height: 20),

                  // 3. A Lista de Histórico Otimizada
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: HistoricoLista(historico: controller.historico),
                    ),
                  ),

                  // 4. Ação Principal (Simular Pagamento)
                  const SizedBox(height: 20),
                  BotaoSimulacao(controller: controller, valor: 450.00),
                ],
              ),
            );
          }),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: const Text(
        'PAJEEH - FREELANCE OS',
        style: TextStyle(
            color: Colors.white70,
            letterSpacing: 2.5,
            fontWeight: FontWeight.w600,
            fontSize: 16),
      ),
      centerTitle: true,
    );
  }
}
