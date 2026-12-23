import 'package:flutter/material.dart';
import 'package:gerenciador/repositorio/product_repository.dart';
import 'package:provider/provider.dart';

// Importe os arquivos que criamos
import 'controlador/product_controller.dart';
import 'controlador/reserve_controller.dart';
import 'interface/home_page.dart';
import 'controlador/product_controller.dart';
import 'repositorio/product_repository.dart';
import 'interface/home_page.dart';
import 'DataBase/db_client.dart';

void main() {
  final productRepository = ProductRepository();
  final dbClient = DbClient();
  runApp(
    MultiProvider(
      providers: [
        // Aqui instanciamos o Repositório e o injetamos no Controller
        ChangeNotifierProvider(
          create: (_) => ProductController(ProductRepository()),
        ),
        // Provider para reservas
        ChangeNotifierProvider(
          create: (context) => ReserveController(productRepository, dbClient),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gerenciador de Estoque',
      debugShowCheckedModeBanner: false, // Oculta a faixa de debug no canto
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true, // Habilita o design Material 3 (opcional, mas recomendado)
      ),
      home: const HomeScreen(),
    );
  }
}
