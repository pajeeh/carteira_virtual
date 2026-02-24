import 'package:intl/intl.dart';

class Formatadores {
  // Cria um formatador estático para o padrão Real Brasileiro
  static String valorReal(double valor) {
    final formatador = NumberFormat.currency(
      locale: 'pt_BR',
      symbol: 'R\$',
      decimalDigits: 2,
    );
    return formatador.format(valor);
  }
}
