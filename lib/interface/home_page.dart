import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controlador/product_controller.dart';
import '../models/product_model.dart';
import 'card_reserva.dart';
import 'interfaceModel/botton_actions.dart';
import 'interfaceModel/my_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, orientation) {
        final isLandscape = orientation == Orientation.landscape;

        return Scaffold(
          appBar: AppBar(title: const Text('Estoque de Produtos')),
          body: Consumer<ProductController>(
            builder: (context, controller, child) {
              if (controller.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.products.isEmpty) {
                return const Center(
                  child: Text(
                    'Nenhum produto no estoque.',
                    style: TextStyle(
                      color: Colors.blueGrey,
                      fontSize: 20,
                    ),
                  ),
                );
              }

              if (isLandscape) {
                return GridView.builder(
                  padding: const EdgeInsets.all(8.0),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 3.2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: controller.products.length,
                  itemBuilder: (context, index) {
                    final product = controller.products[index];
                    return _buildProductCard(context, controller, product);
                  },
                );
              }

              return ListView.builder(
                itemCount: controller.products.length,
                itemBuilder: (context, index) {
                  final product = controller.products[index];
                  return _buildProductCard(context, controller, product);
                },
              );
            },
          ),
          backgroundColor: const Color(0xaab9f8f5),
          floatingActionButton: const BottonActions(),
        );
      },
    );
  }

  Widget _buildProductCard(
    BuildContext context,
    ProductController controller,
    Product product,
  ) {
    return MyCard(
      title: product.name,
      subtitle:
          '${product.quantity} kg | R\$ ${product.pricePerKg.toStringAsFixed(2)}/kg',
      leadingIcon: Icons.inventory_2,
      iconColor: Colors.blue,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'R\$ ${product.totalValue.toStringAsFixed(2)}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => controller.deleteProduct(product.id!),
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_checkout, color: Colors.blue),
            onPressed: () =>
                CardReserva().mostrarDialogoReserva(context, product),
          ),
        ],
      ),
    );
  }
}