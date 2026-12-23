import 'package:family_app/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('the app starts', (tester) async {
    await tester.pumpWidget(const SwapsittersApp());
    expect(find.text('Swapsitters'), findsOneWidget);
  });
}
