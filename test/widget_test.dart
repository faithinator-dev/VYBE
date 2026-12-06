import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vybe/app/vybe_app.dart';

void main() {
  testWidgets('VYBE launches and shows the social feed', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: VybeApp()));
    await tester.pumpAndSettle();

    expect(find.text('VYBE'), findsOneWidget);
    expect(find.text('Your feed'), findsOneWidget);
    expect(find.text('Amara Okafor'), findsOneWidget);
  });
}
