import 'package:carteira_virtual/main.dart';
import 'package:carteira_virtual/controllers/carteira_controller.dart';
import 'package:carteira_virtual/repositories/carteira_repository.dart';
import 'package:carteira_virtual/repositories/sqlite_carteira_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Validação de saldo inicial da carteira',
      (WidgetTester tester) async {
    // Mock ou instância real para o teste
    final repository = ArquivoCarteiraRepository();
    final controller =
        CarteiraController(repository as SqliteCarteiraRepository);

    // Constrói nosso app
    await tester.pumpWidget(CarteiraApp(controller: controller));

    // Verifica se o saldo inicial aparece como R$ 0.00
    expect(find.text('R\$ 0.00'), findsOneWidget);
    expect(find.text('R\$ 450.00'), findsNothing);

    // Simula o clique no botão de entrega
    await tester.tap(find.byType(ElevatedButton));
    await tester.pump(); // Atualiza o estado do widget

    // Verifica se o saldo atualizou após o "recebimento"
    expect(find.text('R\$ 450.00'), findsOneWidget);
  });
}
