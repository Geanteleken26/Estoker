// Dialogo reutilizável para Reservas
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controlador/product_controller.dart';
import '../controlador/reserve_controller.dart';
import '../models/product_model.dart';

/// Widget de Diálogo reutilizável para realizar reservas.
class ReservaDialog extends StatelessWidget {
  final Product produto;
  final bool validarEstoque;
  final String title;
  final String confirmText;
  final String cancelText;

  const ReservaDialog({
    super.key,
    required this.produto,
    this.validarEstoque = true,
    this.title = '',
    this.confirmText = 'Reservar',
    this.cancelText = 'Cancelar',
  });

  /// Atalho estático para exibir o diálogo facilmente em qualquer lugar do aplicativo.
  static Future<void> exibir(
    BuildContext context,
    Product produto, {
    bool validarEstoque = true,
  }) {
    return showDialog(
      context: context,
      builder: (context) => ReservaDialog(
        produto: produto,
        validarEstoque: validarEstoque,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final TextEditingController qtdController = TextEditingController();
    final TextEditingController txtController = TextEditingController();

    final String tituloExibicao =
        title.isEmpty ? 'Reservar ${produto.name}' : title;

    return AlertDialog(
      title: Text(tituloExibicao),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: qtdController,
            keyboardType:
                const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'Quantidade (KG/UN)',
              helperText: 'Disponível: ${produto.quantity}',
            ),
          ),
          TextField(
            controller: txtController,
            keyboardType: TextInputType.text,
            decoration: const InputDecoration(
              labelText: 'Nome do cliente',
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(cancelText),
        ),
        ElevatedButton(
          onPressed: () async {
            final double? quantidadeDigitada = double.tryParse(
                qtdController.text.replaceAll(',', '.'));
            final String nomeCliente = txtController.text.trim();

            if (quantidadeDigitada == null || quantidadeDigitada <= 0) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('Digite uma quantidade válida.')),
              );
              return;
            }

            if (nomeCliente.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('Por favor, digite o nome do cliente.')),
              );
              return;
            }

            if (validarEstoque && quantidadeDigitada > produto.quantity) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Estoque insuficiente para essa reserva!'),
                  backgroundColor: Colors.red,
                ),
              );
              return;
            }

            try {
              final reserveController = Provider.of<ReserveController>(
                  context, listen: false);
              final productController = Provider.of<ProductController>(
                  context, listen: false);

              await reserveController.realizarReserva(
                produto,
                quantidadeDigitada,
                nomeCliente,
                validarEstoque: validarEstoque,
              );

              await productController.loadProducts();

              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Reserva feita com sucesso!'),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            } catch (e) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Erro ao realizar reserva: $e'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            }
          },
          child: Text(confirmText),
        ),
      ],
    );
  }
}