import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:project/view/widgets/custom_action_card.dart';

void main() {
  testWidgets('CustomActionCard renders correctly and registers taps', (
    WidgetTester tester,
  ) async {
    // Arrange: Create a variable to track if the button was clicked
    bool wasTapped = false;

    // Wrap the widget in a MaterialApp and Scaffold
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomActionCard(
            title: 'Science of BiomEat',
            subtitle: 'Learn about gut health',
            icon: Icons.biotech,
            color: Colors.orange,
            onTap: () {
              wasTapped = true;
            },
          ),
        ),
      ),
    );

    // Assert: Prove the UI drew the correct text and icon
    expect(find.text('Science of BiomEat'), findsOneWidget);
    expect(find.text('Learn about gut health'), findsOneWidget);
    expect(find.byIcon(Icons.biotech), findsOneWidget);

    // Act: Simulate a user physically tapping the card
    await tester.tap(find.byType(CustomActionCard));
    // Forces the UI to process the tap
    await tester.pump();

    // Assert: Prove the onTap function actually triggered
    expect(wasTapped, isTrue);
  });
}
