import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oasx/views/args/args_view.dart';

void main() {
  test('date-time year choices include 2027 and 2028 in order', () {
    expect(dateTimeData.first, ['2023', '2024', '2025', '2026', '2027', '2028']);
  });

  testWidgets('date-time picker saves the selected extended year unchanged',
      (tester) async {
    final values = <String>[];
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: DateTimePicker(
          value: '2026-01-01 00:00:00',
          onChange: values.add,
        ),
      ),
    ));
    final state = tester.state<DateTimePickerState>(
      find.byType(DateTimePicker),
    );
    for (final year in ['2027', '2028']) {
      final position = [dateYears.indexOf(year), 0, 0, 0, 0, 0];
      state.onConfirm(<dynamic>[], position);
      expect(state.prePrecess('$year-01-01 00:00:00').first, year);
    }
    expect(values, ['2027-01-01 00:00:00', '2028-01-01 00:00:00']);
  });
}
