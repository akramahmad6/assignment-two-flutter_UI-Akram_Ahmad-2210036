import 'package:flutter_test/flutter_test.dart';

import 'package:assignment_two_flutter_ui/main.dart';

void main() {
  testWidgets('bottom navigation shows the required pages',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Recent Transactions'), findsOneWidget);
    expect(find.text('AKRAM AHMAD'), findsOneWidget);

    await tester.tap(find.text('Reports'));
    await tester.pumpAndSettle();
    expect(find.text('Monthly Spending Report'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('User Profile'), findsOneWidget);
    expect(find.text('2210036@iub.edu.bd'), findsOneWidget);
  });
}
