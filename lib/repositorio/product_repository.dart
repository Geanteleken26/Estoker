import '../DataBase/database_helper.dart';
import '../models/product_model.dart';

class ProductRepository {
  // 2. Aqui nós instanciamos o Singleton do banco
  final DatabaseHelper _dbHelper = DatabaseHelper();

  Future<List<Product>> fetchAllProducts() async {
    // Agora ele acha a referência perfeitamente
    return await _dbHelper.getAllProducts();
  }

  Future<void> saveProduct(Product product) async {
    await _dbHelper.insertProduct(product);
  }

  Future<void> removeProduct(int id) async {
    await _dbHelper.deleteProduct(id);
  }

  // Adicione isto logo abaixo dos métodos que já existem:

  // Ponte para atualizar um produto existente
  Future<void> updateProduct(Product product) async {
    await _dbHelper.updateProduct(product);
  }

  // Ponte para salvar na tabela de reservados
  Future<void> reserveProduct(Product product) async {
    await _dbHelper.insertReservado(product);
  }
}

