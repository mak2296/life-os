import 'package:flutter_test/flutter_test.dart';
import 'package:life_os/core/date/day_key.dart';

void main() {
  group('DayKey', () {
    test('formats a local calendar date', () {
      expect(DayKey.fromLocal(DateTime(2026, 1, 2)).value, '2026-01-02');
    });

    test('uses calendar arithmetic across month and year boundaries', () {
      expect(DayKey.parse('2024-02-28').addCalendarDays(1).value, '2024-02-29');
      expect(DayKey.parse('2026-12-31').addCalendarDays(1).value, '2027-01-01');
    });

    test('rejects impossible dates', () {
      expect(() => DayKey.parse('2026-02-30'), throwsFormatException);
    });
  });
}

