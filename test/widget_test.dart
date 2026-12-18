import 'package:doctor_booking/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('DoctorBookingApp renders search bar and filter chip',
      (WidgetTester tester) async {
    await tester.pumpWidget(const DoctorBookingApp());
    await tester.pump();

    expect(find.text('Book a Doctor'), findsOneWidget);
    expect(find.text('Available Only'), findsOneWidget);

    // Advance past the initial mock repository search delay so no pending timers remain.
    await tester.pump(const Duration(seconds: 2));
  });
}
