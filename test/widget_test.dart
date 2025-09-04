import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nyumba_hub/main.dart';

void main() {
  testWidgets('Welcome Screen UI Test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const NyumbaHubApp());

    // This is the corrected line:
    expect(find.text('Welcome to Nyumba Hub'), findsOneWidget);

    // Verify that the tagline is present.
    expect(find.text('Your Property, Simplified.'), findsOneWidget);

    // Verify that the "GET STARTED" button is on the screen.
    expect(find.widgetWithText(ElevatedButton, 'GET STARTED'), findsOneWidget);
    
    // Verify there is a home icon.
    expect(find.byIcon(Icons.home_work), findsOneWidget);
  });
}