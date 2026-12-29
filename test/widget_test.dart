import 'package:flutter_test/flutter_test.dart';
import 'package:lab6/main.dart';

void main() {
  testWidgets('Lab 6 menu renders all chapter 6 examples', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('บทที่ 6 การจัดการฟอร์มและการรับข้อมูล'), findsOneWidget);
    expect(find.text('6.2 ActivityForm'), findsOneWidget);
    expect(find.text('6.3.2 ControllerExample'), findsOneWidget);
    expect(find.text('6.3.4 StudentRegisterForm'), findsOneWidget);
    expect(find.text('6.4.1 RadioGroup & RadioListTile'), findsOneWidget);
    expect(find.text('6.4 AddActivityForm'), findsOneWidget);
    expect(find.text('6.5 DateWidget'), findsOneWidget);
  });
}
