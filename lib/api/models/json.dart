// Lenient JSON readers shared by the API models. Internal: not exported from api.dart.

typedef Json = Map<String, dynamic>;

Json asJson(Object? value) {
  if (value is Map<String, dynamic>) return value;
  if (value is Map) return Map<String, dynamic>.from(value);
  return <String, dynamic>{};
}

/// Nested object that may be `null`.
T? readObjectOrNull<T>(Object? value, T Function(Json json) parse) => value is Map ? parse(asJson(value)) : null;

int readInt(Object? value, [int fallback = 0]) => readIntOrNull(value) ?? fallback;

int? readIntOrNull(Object? value) {
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

double readDouble(Object? value, [double fallback = 0]) => readDoubleOrNull(value) ?? fallback;

double? readDoubleOrNull(Object? value) {
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value);
  return null;
}

String readString(Object? value) => value?.toString() ?? '';

String? readStringOrNull(Object? value) => value?.toString();

bool readBool(Object? value, {bool fallback = false}) => value is bool ? value : fallback;

bool? readBoolOrNull(Object? value) => value is bool ? value : null;

/// RFC3339 timestamp, converted to local time.
DateTime? readDateTimeOrNull(Object? value) => value is String ? DateTime.tryParse(value)?.toLocal() : null;

DateTime readDateTime(Object? value) => readDateTimeOrNull(value) ?? DateTime.fromMillisecondsSinceEpoch(0);

/// `YYYY-MM-DD` date, as local midnight.
DateTime? readDateOrNull(Object? value) {
  final parsed = value is String ? DateTime.tryParse(value) : null;
  return parsed == null ? null : DateTime(parsed.year, parsed.month, parsed.day);
}

DateTime readDate(Object? value) => readDateOrNull(value) ?? DateTime(1970);

String writeDateTime(DateTime value) => value.toUtc().toIso8601String();

String? writeDateTimeOrNull(DateTime? value) => value?.toUtc().toIso8601String();

String writeDate(DateTime value) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${value.year.toString().padLeft(4, '0')}-${two(value.month)}-${two(value.day)}';
}

List<T> readList<T>(Object? value, T Function(Json json) parse) {
  if (value is! List) return <T>[];
  return [
    for (final item in value)
      if (item is Map) parse(asJson(item)),
  ];
}

List<String> readStringList(Object? value) {
  if (value is! List) return <String>[];
  return [
    for (final item in value)
      if (item != null) item.toString(),
  ];
}

List<int> readIntList(Object? value) {
  if (value is! List) return <int>[];
  return [for (final item in value) ?readIntOrNull(item)];
}

/// Percent lists such as `trend` or `scores`; null entries are skipped.
List<double> readDoubleList(Object? value) {
  if (value is! List) return <double>[];
  return [for (final item in value) ?readDoubleOrNull(item)];
}

List<Json> readJsonList(Object? value) {
  if (value is! List) return <Json>[];
  return [
    for (final item in value)
      if (item is Map) asJson(item),
  ];
}
