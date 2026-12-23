// Exibição de reservas
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Essencial para conectar com o main.dart
import 'package:gerenciador/controlador/reserve_controller.dart';
import 'card_reserva.dart';

class InterfaceReserva extends StatefulWidget {
  const InterfaceReserva({super.key});

  @override
  State<InterfaceReserva> createState() => _InterfaceReservaState();
}

class _InterfaceReservaState extends State<InterfaceReserva> {
  @override
  void initState() {
    super.initState();
    // Carrega as reservas salvas no banco assim que a tela abre
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ReserveController>(context, listen: false).carregarReservas();
    });
  }

  @override
  Widget build(BuildContext context) {
    final reserveController = Provider.of<ReserveController>(context);

    return OrientationBuilder(
      builder: (context, orientation) {
        final isLandscape = orientation == Orientation.landscape;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Lista de Reservas'),
          ),
          body: reserveController.listaDeReservas.isEmpty
              ? const Center(child: Text('Nenhuma reserva feita ainda.'))
              : isLandscape
                  ? GridView.builder(
                      padding: const EdgeInsets.all(8.0),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 3.2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                      ),
                      itemCount: reserveController.listaDeReservas.length,
                      itemBuilder: (context, index) {
                        final reserva =
                            reserveController.listaDeReservas[index];
                        return CardReserva(reserva: reserva);
                      },
                    )
                  : ListView.builder(
                      itemCount: reserveController.listaDeReservas.length,
                      itemBuilder: (context, index) {
                        final reserva =
                            reserveController.listaDeReservas[index];
                        return CardReserva(reserva: reserva);
                      },
                    ),
          backgroundColor: Colors.white60,
        );
      },
    );
  }
}