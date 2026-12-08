class DayKey implements Comparable<DayKey> {
  const DayKey._(this.value);

  factory DayKey.fromLocal(DateTime dateTime) {
    final local = dateTime.toLocal();
    return DayKey._(
      '${local.year.toString().padLeft(4, '0')}-'
      '${local.month.toString().padLeft(2, '0')}-'
      '${local.day.toString().padLeft(2, '0')}',
    );
  }

  factory DayKey.parse(String value) {
    final match = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(value);
    if (match == null) throw FormatException('Invalid day key', value);
    final date = DateTime(
      int.parse(match.group(1)!),
      int.parse(match.group(2)!),
      int.parse(match.group(3)!),
    );
    if (DayKey.fromLocal(date).value != value) {
      throw FormatException('Invalid calendar date', value);
    }
    return DayKey._(value);
  }

  final String value;

  DateTime get asLocalDate {
    final parts = value.split('-').map(int.parse).toList(growable: false);
    return DateTime(parts[0], parts[1], parts[2]);
  }

  DayKey addCalendarDays(int days) => DayKey.fromLocal(
    DateTime(asLocalDate.year, asLocalDate.month, asLocalDate.day + days),
  );

  @override
  int compareTo(DayKey other) => value.compareTo(other.value);

  @override
  bool operator ==(Object other) => other is DayKey && value == other.value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

