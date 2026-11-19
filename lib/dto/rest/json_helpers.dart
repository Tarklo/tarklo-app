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

String jsonString(dynamic value, {String fallback = ''}) {
  if (value == null) return fallback;
  return value.toString();
}

int jsonInt(dynamic value, {int fallback = 0}) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value?.toString() ?? '') ?? fallback;
}

double jsonDouble(dynamic value, {double fallback = 0}) {
  if (value is num) return value.toDouble();
  return double.tryParse(value?.toString() ?? '') ?? fallback;
}

List<String> jsonStringList(dynamic value) {
  if (value is List) {
    return value.map((e) => e.toString()).toList();
  }
  return [];
}

List<int> jsonIntList(dynamic value) {
  if (value is List) {
    return value.map((e) => jsonInt(e)).toList();
  }
  return [];
}

List<T> pageItems<T>(List<T> items, int limit, int offset) {
  if (offset >= items.length) return [];
  return items.skip(offset).take(limit).toList();
}

String subjectFromTags(dynamic tags) {
  final list = jsonStringList(tags);
  return list.isEmpty ? '' : list.first;
}

List<String> variableIdsFromConfig(dynamic config) {
  if (config is Map) {
    return config.keys.map((key) => key.toString()).toList();
  }
  return [];
}

List<String> gradingCriteriaFromJson(dynamic value) {
  if (value is List) return jsonStringList(value);
  if (value is Map) {
    final items = value['rubric_items'] ?? value['rubricItems'];
    if (items is List) {
      return items
          .map((item) {
            if (item is Map) return jsonString(item['description']);
            return item.toString();
          })
          .where((text) => text.isNotEmpty)
          .toList();
    }
  }
  return [];
}

Map<String, dynamic> gradingCriteriaToJson(List<String>? criteria) {
  return {
    'keywords': <String>[],
    'rubric_items': [
      for (final item in criteria ?? const <String>[])
        {'description': item, 'points': 0},
    ],
  };
}

List<String> tagsFromSubject(String subject) {
  if (subject.trim().isEmpty) return [];
  return [subject];
}
