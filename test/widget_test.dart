import 'package:campus_life/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows the login screen', (tester) async {
    await tester.pumpWidget(const CampusLifeApp());
    expect(find.text('Campus Life'), findsWidgets);
    expect(find.text('Log in'), findsOneWidget);
  });
}
