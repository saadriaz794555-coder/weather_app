
import 'package:flutter_test/flutter_test.dart';
import 'package:weatherapp/main.dart';

void main() {
  testWidgets('Weatherly home screen loads', (WidgetTester tester) async {
    await tester.pumpWidget(const WeatherApp());

    expect(find.text('WEATHERLY'), findsOneWidget);
  });
}
