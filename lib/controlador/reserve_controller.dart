import 'package:flutter/material.dart';
import '../models/client_model.dart';
import '../models/product_model.dart';
import '../repositorio/product_repository.dart';
import '../DataBase/db_client.dart'; // Ajuste o caminho conforme sua pasta

class ReserveController extends ChangeNotifier {
  final ProductRepository _repository;
  final DbClient _dbClient; // <-- Nova ponte para falar com a tabela Clientes

  // Agora o construtor pede as duas conexões
  ReserveController(this._repository, this._dbClient);

  List<ClientModel> listaDeReservas = [];

  Future<void> carregarReservas() async {
    try {
      // O DbClient já tem esse método pronto!
      listaDeReservas = await _dbClient.getAllClients();
      notifyListeners(); // Avisa a tela para se desenhar de novo
    } catch (e) {
      print('Erro ao carregar reservas: $e');
    }
  }

  // Recebemos o nome do cliente que será digitado na Interface
  Future<void> realizarReserva(
    Product produtoDesejado,
    double valorReservado,
    String nomeCliente, {
    bool validarEstoque = true,
  }) async {

    if (valorReservado <= 0) {
      throw Exception('Valor de reserva inválido.');
    }

    if (validarEstoque && valorReservado > produtoDesejado.quantity) {
      throw Exception('Valor de reserva maior que o estoque disponível.');
    }

    try {
      // 1. O Cálculo e atualização do produto principal
      double novoEstoque = produtoDesejado.quantity - valorReservado;

      Product produtoAtualizado = Product(
        id: produtoDesejado.id,
        name: produtoDesejado.name,
        pricePerKg: produtoDesejado.pricePerKg,
        quantity: novoEstoque,
      );
      await _repository.updateProduct(produtoAtualizado);

      // 2. Insere na tabela 'reservados'
      Product registroReserva = Product(
        name: produtoDesejado.name,
        pricePerKg: produtoDesejado.pricePerKg,
        quantity: valorReservado,
      );
      await _repository.reserveProduct(registroReserva);

      // 3. A NOVIDADE: Cria o Cliente e salva no banco!
      ClientModel novoCliente = ClientModel(
        nome: nomeCliente,
        pReservado: produtoDesejado.name, // Pega o nome do produto automaticamente
        // Usamos .toInt() porque no ClientModel você definiu quantidade como Int
        // Se a quantidade puder ser quebrada (ex: 1.5kg), sugiro mudar no Model para double depois!
        quantidade: valorReservado.toInt(),
      );

      await _dbClient.insertClient(novoCliente); // Salva na tabela Clientes
      await carregarReservas(); // Recarrega a lista de reservas do banco para a memória

      // 4. Avisa a interface
      notifyListeners();

    } catch (e) {
      print('🚨 [ERRO EM RESERVE CONTROLLER]: Falha ao processar reserva: $e');
      rethrow;
    }
  }
}