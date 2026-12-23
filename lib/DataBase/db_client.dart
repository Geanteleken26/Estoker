// Banco de dados do cliente

import 'package:sqflite/sqflite.dart';
import '../models/client_model.dart';
import 'database_helper.dart'; // Ajuste o caminho se necessário

class DbClient {
  // Pega exatamente a mesma instância (Singleton) que os produtos usam
  final DatabaseHelper _dbHelper = DatabaseHelper();

  // ==========================================
  // OPERAÇÕES CRUD DE CLIENTES
  // ==========================================

  // INSERIR
  Future<int> insertClient(ClientModel client) async {
    try {
      Database db = await _dbHelper.database; // Pede a conexão para o Helper
      int id = await db.insert('clientes', client.toMap());
      print('>>> [DB CLIENTE] Sucesso ao inserir cliente ID: $id - ${client.toMap()}');
      return id;
    } catch (e) {
      print('🚨 [ERRO DB CLIENTE] Falha ao inserir: $e');
      rethrow;
    }
  }

  // LER TODOS
  Future<List<ClientModel>> getAllClients() async {
    try {
      Database db = await _dbHelper.database;
      final List<Map<String, dynamic>> maps = await db.query('clientes');
      print('>>> [DB CLIENTE] getAllClients retornou ${maps.length} registros: $maps');

      return List.generate(maps.length, (i) {
        return ClientModel.fromMap(maps[i]);
      });
    } catch (e) {
      print('🚨 [ERRO DB CLIENTE] Falha ao consultar registros: $e');
      rethrow;
    }
  }

  // ATUALIZAR
  Future<int> updateClient(ClientModel client) async {
    Database db = await _dbHelper.database;
    return await db.update(
      'clientes',
      client.toMap(),
      where: 'id = ?',
      whereArgs: [client.id],
    );
  }

  // DELETAR
  Future<int> deleteClient(int id) async {
    Database db = await _dbHelper.database;
    return await db.delete(
      'clientes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}