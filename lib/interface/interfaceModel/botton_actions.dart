import 'package:flutter/material.dart';
import '../add_product_form.dart';
import '../interface_reserve.dart';


class BottonActions extends StatelessWidget {
  const BottonActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FloatingActionButton(
          heroTag: 'btnAdd', // Evita erro se tiver múltiplos FABs na tela
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => const AddProductForm(),
            );
          },
          child: const Icon(Icons.add),
        ),
        const SizedBox(height: 16), // Dá um espacinho entre os dois botões!
        FloatingActionButton(
          heroTag: 'btnReserve',
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => const InterfaceReserva(),
            );
          },
          child: const Icon(Icons.shopping_cart, color: Colors.blueGrey),
        ),
      ],
    );
  }
}