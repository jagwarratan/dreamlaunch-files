// Basic Flutter widget test for MandiMitra.

import 'package:flutter_test/flutter_test.dart';
import 'package:mandi_mitra/main.dart';

void main() {
  testWidgets('MandiMitra app smoke test', (WidgetTester tester) async {
    // Build MandiMitra app widget tree
    await tester.pumpWidget(const MandiMitraApp());

    // Verify MandiMitra title or elements are present
    expect(find.text('MandiMitra'), findsWidgets);
  });
}
