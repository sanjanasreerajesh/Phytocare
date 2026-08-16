// Basic smoke test for PhytoCare.
//
// Verifies that PhytoCareApp can be instantiated and that the widget tree
// contains a MaterialApp. The full app requires Hive + Providers (set up
// in main()), so we build only PhytoCareApp directly here.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:phytocare/main.dart';

void main() {
  testWidgets('PhytoCareApp smoke test — widget tree contains MaterialApp',
      (WidgetTester tester) async {
    // Build PhytoCareApp without running the full main() bootstrap so we
    // avoid Hive and Provider initialization in the test environment.
    await tester.pumpWidget(const PhytoCareApp());

    // The root widget should produce at least one MaterialApp in the tree.
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
