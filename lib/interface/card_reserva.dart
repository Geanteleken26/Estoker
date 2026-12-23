import 'package:flutter/material.dart';
import '../models/client_model.dart';
import '../models/product_model.dart';
import 'reserve_dialog.dart';
import 'interfaceModel/my_card.dart';

/// Componente de Card especializado para exibições e ações de Reserva.
/// Utiliza a base reutilizável [MyCard].
class CardReserva extends StatelessWidget {
  final ClientModel? reserva;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const CardReserva({
    super.key,
    this.reserva,
    this.onTap,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (reserva == null) {
      return const SizedBox.shrink();
    }

    return MyCard(
      title: reserva!.pReservado,
      subtitle: 'Cliente: ${reserva!.nome}',
      leadingIcon: Icons.shopping_bag,
      iconColor: Colors.orange,
      onTap: onTap,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${reserva!.quantidade} Kg/Un',
            style: const TextStyle(
              color: Colors.green,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (onDelete != null)
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: onDelete,
            ),
        ],
      ),
    );
  }

  /// Atalho para exibir o diálogo de reserva reutilizável [ReservaDialog]
  void mostrarDialogoReserva(BuildContext context, Product produto, {bool validarEstoque = true}) {
    ReservaDialog.exibir(context, produto, validarEstoque: validarEstoque);
  }
}