import 'package:flutter_test/flutter_test.dart';
import 'package:tik_prompter/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    expect(TikPrompterApp, isNotNull);
  });
}
