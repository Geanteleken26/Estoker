// Classe modelo do cliente

class ClientModel {
  int? id;
  String nome;
  String pReservado; // Nome do produto reservado
  int quantidade;

  // Construtor
  ClientModel({
    this.id,
    required this.nome,
    required this.pReservado,
    required this.quantidade,
  });

  // Converte do Objeto Dart para Map (Para salvar no SQLite)
  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'nome': nome,
      'pReservado': pReservado,
      'quantidade': quantidade,
    };

    // Só envia o ID se não for nulo (deixa o banco criar sozinho)
    if (id != null) {
      map['id'] = id;
    }

    return map;
  }

  // Converte do Map do SQLite de volta para Objeto Dart (Para ler do banco)
  factory ClientModel.fromMap(Map<String, dynamic> map) {
    return ClientModel(
      id: map['id'],
      nome: map['nome'] ?? '',
      pReservado: map['pReservado'] ?? '',
      quantidade: (map['quantidade'] as num?)?.toInt() ?? 0,
    );
  }
}