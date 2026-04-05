import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:swift_shop/main.dart';

void main() {
  testWidgets('App renders home screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: SwiftShopApp()),
    );
    await tester.pump();

    expect(find.text('SwiftShop'), findsOneWidget);
    expect(find.text('Premium Electronics'), findsOneWidget);
  });
}
