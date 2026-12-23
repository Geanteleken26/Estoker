class Product {
  int? id;
  String name;
  double pricePerKg;
  double quantity;
  double get totalValue => pricePerKg * quantity;

  Product({
    this.id,
    required this.name,
    required this.pricePerKg,
    required this.quantity,
  });

  // Converte de Objeto Dart para Map (Para salvar no sqflite)
  Map<String, dynamic> toMap() {
    final map = <String, dynamic> {
      'id': id,
      'name': name,
      'pricePerKg': pricePerKg,
      'quantity': quantity,
    };
    // Só envia o ID se ele não for nulo (deixa o banco criar sozinho)
      if (id != null) {
      map['id'] = id;
    }
      return map;
  }
  // Converte de Map do sqflite para Objeto Dart (Para ler do banco)
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      pricePerKg: map['pricePerKg'],
      quantity: map['quantity'],
    );
  }
}