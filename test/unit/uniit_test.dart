// Testes de unidade
import 'package:flutter_test/flutter_test.dart';
import 'package:gerenciador/models/product_model.dart';
import 'package:gerenciador/validacao/form_valudators.dart';

void main() {
  group('Testes de Unidade - Produto e Validações', () {
    test('Deve calcular o valor total do produto corretamente', () {
      final produto = Product(
        name: 'Maçã',
        pricePerKg: 10.0,
        quantity: 2.5,
      );

      expect(produto.totalValue, equals(25.0));
    });

    test('Deve validar números positivos no formulário', () {
      final resultadoInvalido = FormValidators.validatePositiveNumber(
          '-5', 'Preço');
      final resultadoValido = FormValidators.validatePositiveNumber(
          '10,50', 'Preço');

      expect(resultadoInvalido, equals('O valor deve ser maior que zero'));
      expect(resultadoValido, isNull);
    });

    test('Deve converter Product de e para Map (SQLite)', () {
      final produtoOriginal = Product(
        id: 1,
        name: 'Banana',
        pricePerKg: 5.0,
        quantity: 4.0,
      );

      final map = produtoOriginal.toMap();
      final produtoConvertido = Product.fromMap(map);

      expect(produtoConvertido.name, equals('Banana'));
      expect(produtoConvertido.totalValue, equals(20.0));



      });



    });
  }