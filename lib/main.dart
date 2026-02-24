import 'package:flutter/material.dart';
import 'repositories/sqlite_carteira_repository.dart';
import 'controllers/carteira_controller.dart';
import 'views/dashboard_view.dart';

void main() {
  // Configuração das Dependências: Trocamos o motor aqui!
  final repository = SqliteCarteiraRepository();
  final controller = CarteiraController(repository);

  runApp(CarteiraApp(controller: controller));
}

class CarteiraApp extends StatelessWidget {
  final CarteiraController controller;

  const CarteiraApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: DashboardView(controller: controller),
    );
  }
}
