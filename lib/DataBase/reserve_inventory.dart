// RESERVAR
import 'package:sqflite/sqflite.dart';

import '../models/product_model.dart';
import 'database_helper.dart';
class ReservadosRepository {

  // Pega a conexão que já está aberta.
  final DatabaseHelper _dbHelper = DatabaseHelper();

  // 3. Crie um "atalho" para facilitar o acesso à instância do banco
  Future<Database> get _db async => await _dbHelper.database;

  // Sua função de reservar
  Future<void> reservarQuantidade(Product product, double quantidadeParaReservar) async {
    // 4. Aqui você acessa a instância do banco!
    Database db = await _db;

    // Executa a transação usando a conexão compartilhada
    await db.transaction((txn) async {

      // Verifica o estoque atual
      final List<Map<String, dynamic>> resultado = await txn.query(
        'products',
        where: 'id = ?',
        whereArgs: [product.id],
      );

      if (resultado.isEmpty) {
        throw Exception('Produto não encontrado.');
      }

      final double estoqueAtual = resultado.first['quantity'];

      if (estoqueAtual < quantidadeParaReservar) {
        throw Exception('Estoque insuficiente para reservar.');
      }

      // Subtrai do produto principal
      final double novoEstoque = estoqueAtual - quantidadeParaReservar;
      await txn.update(
        'products',
        {'quantity': novoEstoque},
        where: 'id = ?',
        whereArgs: [product.id],
      );

      // Insere na tabela de reservados
      await txn.insert(
        'reservados',
        {
          'produto_id': product.id,
          'name': product.name,
          'pricePerKg': product.pricePerKg,
          'quantity': quantidadeParaReservar,
        },
      );
    });
  }
}