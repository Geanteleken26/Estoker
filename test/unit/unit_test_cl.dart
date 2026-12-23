// Testa se o cliente está sendo criado corretamente

import 'package:flutter_test/flutter_test.dart';
import 'package:gerenciador/models/client_model.dart';

void main() {
  group('Testa se o cliente esta sendo inserido corretamente', () {
    test('Deve validar os atributos do cliente corretamente', () {
      final cli = ClientModel(
        nome: 'boil',
        pReservado: 'jui',
        quantidade: 2,
      );

      expect(cli.nome, equals('boil'));
      expect(cli.pReservado, equals('jui'));
      expect(cli.quantidade, equals(2));
    });
  });
}