Map<String, dynamic> asJsonMap(dynamic data) {
  return Map<String, dynamic>.from(data as Map);
}

List<T> mapJsonList<T>(dynamic data, T Function(Map<String, dynamic>) parse) {
  if (data == null) return [];
  return (data as List).map((e) => parse(asJsonMap(e))).toList();
}

DateTime? parseDateTime(dynamic value) {
  if (value == null) return null;
  if (value is DateTime) return value;
  return DateTime.tryParse(value.toString());
}

DateTime parseRequiredDateTime(dynamic value) {
  return parseDateTime(value) ?? DateTime.fromMillisecondsSinceEpoch(0);
}
