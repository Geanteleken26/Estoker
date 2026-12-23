import '../models/product_model.dart';
import '../repositorio/product_repository.dart';

class ReservaService {
  // A ligação com repositório do banco de dados
  final ProductRepository _repository;

  // Construtor: quem chamar essa classe TEM que passar o repositório
  ReservaService(this._repository);

  Future<void> processarReserva(Product produtoOriginal, double quantidadeParaReservar) async {
    // 1. Faz a matemática
    double novoEstoque = produtoOriginal.quantity - quantidadeParaReservar;

    // 2. Atualiza o produto na tabela original
    Product produtoAtualizado = Product(
      id: produtoOriginal.id,
      name: produtoOriginal.name,
      pricePerKg: produtoOriginal.pricePerKg,
      quantity: novoEstoque,
    );
    await _repository.updateProduct(produtoAtualizado);

    // 3. Salva a reserva
    Product reserva = Product(
      name: produtoOriginal.name,
      pricePerKg: produtoOriginal.pricePerKg,
      quantity: quantidadeParaReservar,
    );
    await _repository.reserveProduct(reserva);

    // ATENÇÃO: O loadProducts() NÃO fica mais aqui.
    // Quem atualiza a tela é o Controller lá na UI.
  }
}