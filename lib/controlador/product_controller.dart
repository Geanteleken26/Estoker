import 'package:flutter/material.dart';
import 'package:gerenciador/repositorio/product_repository.dart';

import '../models/product_model.dart';
import 'reserve_service.dart';

class ProductController extends ChangeNotifier {
  final ProductRepository _repository;



  List<Product> _products = [];


  bool _isLoading = false;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;

  // Injeção de dependência do repositório
  ProductController(this._repository) {
    loadProducts();
  }

  Future<void> loadProducts() async {
    _isLoading = true;
    notifyListeners();

    try {
      _products = await _repository.fetchAllProducts();
    } catch (e) {
      print('Erro ao carregar produtos: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addProduct(Product product) async {
    await _repository.saveProduct(product);
    await loadProducts();
    notifyListeners();
  }


  Future<void> deleteProduct(int id) async {
    await _repository.removeProduct(id);
    await loadProducts();
  }

  Future<void> reservarProduto(Product produto, double quantidade) async {
    try {
      // 1. Chama o seu arquivo separado (Service), passando a variável _repository que o Controller já tem!
      final reservaService = ReservaService(_repository);

      // 2. Manda o serviço fazer o trabalho sujo de matemática e banco de dados
      await reservaService.processarReserva(produto, quantidade);

      // 3. Quando o serviço terminar com sucesso, o Controller recarrega a lista para a UI
      await loadProducts();

    } catch (e) {
      print('🚨 [ERRO NA RESERVA]: $e');
      rethrow; // Joga o erro para a tela (caso o usuário tente reservar mais do que tem, por exemplo)
    }
  }
}