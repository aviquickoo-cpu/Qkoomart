import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:quickoo_mart/main.dart';
import 'package:quickoo_mart/state/store_state.dart';

void main() {
  testWidgets('Quickoo Mart renders Home and switches tabs',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => StoreState(),
        child: const QuickooMartApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Quickoo Mart'), findsWidgets);
    expect(find.text('Flagship Audio & Phones'), findsOneWidget);

    await tester.tap(find.text('Browse'));
    await tester.pumpAndSettle();
    expect(find.text('In Stock Today'), findsOneWidget);

    await tester.tap(find.text('Cart'));
    await tester.pumpAndSettle();
    expect(find.text('Order summary'), findsOneWidget);

    await tester.tap(find.text('Account'));
    await tester.pumpAndSettle();
    expect(find.text('Aarav Sharma'), findsOneWidget);
  });
}
