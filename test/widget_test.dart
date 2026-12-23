// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gerenciador/DataBase/db_client.dart';
import 'package:gerenciador/interface/add_product_form.dart';

import 'package:gerenciador/main.dart';
import 'package:gerenciador/models/client_model.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {

    // Adiociona como parâmetro a classe que adicionao produto
    await tester.pumpWidget(const AddProductForm());

    





    await tester.pump();


    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
