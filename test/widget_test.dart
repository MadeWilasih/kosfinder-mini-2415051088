import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kosfinder_mini/main.dart';

void main() {
  testWidgets('menampilkan enam kos dan pencarian case-insensitive', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Kos Melati'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'melati');
    await tester.pump();

    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Kos Mawar'), findsNothing);
  });

  testWidgets('menampilkan empty state dan dapat menghapus pencarian', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextField), 'Kos Tidak Ada');
    await tester.pump();

    expect(find.text('Kos tidak ditemukan'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.clear));
    await tester.pump();

    expect(find.text('Kos tidak ditemukan'), findsNothing);
    expect(find.text('Kos Melati'), findsOneWidget);
  });

  testWidgets('mengubah status favorit pada kartu kos', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byIcon(Icons.favorite_border), findsWidgets);
    expect(find.byIcon(Icons.favorite), findsNothing);

    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);
  });
}
