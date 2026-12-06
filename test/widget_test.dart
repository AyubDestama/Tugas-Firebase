import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tp_mod13_firebase/main.dart';

void main() {
  testWidgets('Menampilkan judul halaman Modul 14 - Firebase',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: HomePage(),
      ),
    );

    expect(find.text('Modul 14 - Firebase'), findsOneWidget);
  });
}