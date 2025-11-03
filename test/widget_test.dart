import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:calculadora_imc/main.dart';

void main() {
  testWidgets('Calculadora IMC smoke test', (WidgetTester tester) async {    
    await tester.pumpWidget(const CalculadoraIMC());
    
    expect(find.text('Calculadora de IMC'), findsOneWidget);
    
    expect(find.byType(TextField), findsNWidgets(2));
    
    expect(find.text('CALCULAR'), findsOneWidget);
  });
}
