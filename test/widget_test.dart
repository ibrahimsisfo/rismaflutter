import 'package:flutter_test/flutter_test.dart';
import 'package:risma_drama/main.dart';

void main() {
  testWidgets('Aplikasi terbuka di halaman login', (tester) async {
    await tester.pumpWidget(const DramaPickApp());

    expect(find.byType(LoginPage), findsOneWidget);
  });
}