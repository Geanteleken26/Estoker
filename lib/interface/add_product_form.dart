import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controlador/product_controller.dart';
import '../models/product_model.dart';
import '../validacao/form_valudators.dart';


class AddProductForm extends StatefulWidget {
  const AddProductForm({super.key});

  @override
  State<AddProductForm> createState() => _AddProductFormState();
}

class _AddProductFormState extends State<AddProductForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _quantityController = TextEditingController();

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // Se validou, cria o objeto produto
      try {
        final newProduct = Product(
          name: _nameController.text.trim(),
          pricePerKg: double.parse(_priceController.text.replaceAll(',', '.')),
          quantity: double.parse(_quantityController.text.replaceAll(',', '.')),
        );

        // Chama o controller e fecha o modal
        Provider.of<ProductController>(context, listen: false).addProduct(
            newProduct);
        Navigator.pop(context);
      } catch (e){
        // 4. Se o double.parse quebrar, cai aqui!
        print('🚨 [ERRO DE PARSE]: Falha ao converter os valores: $e');

        // Exibe um aviso ao usuário sobre o erro
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
            content: Text('Erro ao ler os números. Verifique o Preço e Quantidade.'),
    backgroundColor: Colors.red,
            ),
        );
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16, right: 16, top: 16,
      ),
      child: Form(
        key: _formKey, // Essencial para a validação
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Nome do Produto'),
              validator: (val) => FormValidators.validateRequiredText(val, 'Nome'),
            ),
            TextFormField(
              controller: _priceController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Valor por Kg (R\$)/ UN'),
              validator: (val) => FormValidators.validatePositiveNumber(val, 'Valor'),
            ),
            TextFormField(
              controller: _quantityController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Quantidade (Kg)/ Unidade'),
              validator: (val) => FormValidators.validatePositiveNumber(val, 'Quantidade'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitForm,
              child: const Text('Salvar Produto'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}