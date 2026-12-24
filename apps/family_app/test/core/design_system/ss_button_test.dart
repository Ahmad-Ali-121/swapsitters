import 'package:family_app/core/design_system/design_system.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('while loading, shows a spinner and ignores taps', (tester) async {
    // SET UP
    var taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SsButton(
            label: 'Tap me',
            isLoading: true,
            onPressed: () => taps++,
          ),
        ),
      ),
    );

    // DO
    await tester.tap(find.byType(SsButton));

    // CHECK
    expect(find.byType(CircularProgressIndicator), findsOneWidget);   // the spinner widget
    expect(find.text("Tap me"), findsNothing);                 // the label must be gone
    expect(taps, 0);
  });
}