/// Helper to convert MongoDB _id to id and handle common JSON transformations
Map<String, dynamic> normalizeJson(Map<String, dynamic> json) {
  final normalized = <String, dynamic>{};

  json.forEach((key, value) {
    // Handle null values
    if (value == null) {
      normalized[key] = null;
      return;
    }

    // Convert _id to id
    if (key == '_id' && !normalized.containsKey('id')) {
      normalized['id'] = value.toString();
      return;
    }

    // Handle nested objects (including category)
    if (value is Map<String, dynamic>) {
      final nested = normalizeJson(value);
      // For category objects, ensure id, name, type are strings
      if (key == 'category' && nested.isNotEmpty) {
        if (nested['id'] != null) nested['id'] = nested['id'].toString();
        if (nested['name'] != null) nested['name'] = nested['name'].toString();
        if (nested['type'] != null) nested['type'] = nested['type'].toString();
      }
      normalized[key] = nested;
    } else if (value is List) {
      normalized[key] = value.map((item) {
        if (item is Map<String, dynamic>) {
          return normalizeJson(item);
        }
        return item;
      }).toList();
    } else {
      // For other types, ensure id, type, and category_id are strings
      if (key == 'id' || key == 'type' || key == 'category_id') {
        normalized[key] = value.toString();
      } else {
        normalized[key] = value;
      }
    }
  });

  // Ensure id exists (from _id if needed)
  if (!normalized.containsKey('id') && json.containsKey('_id')) {
    normalized['id'] = json['_id'].toString();
  }

  return normalized;
}

List<Map<String, dynamic>> normalizeJsonList(List<dynamic> list) {
  return list.map((item) {
    if (item is Map<String, dynamic>) {
      return normalizeJson(item);
    }
    return item as Map<String, dynamic>;
  }).toList();
}
