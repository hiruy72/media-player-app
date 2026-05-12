import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sona_player/main.dart';

void main() {
  testWidgets('SONA app mounts', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: SonaApp()));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(SonaApp), findsOneWidget);
  });
}
