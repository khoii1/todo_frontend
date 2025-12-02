import 'database_helper.dart';

class EventLocalDataSource {
  final DatabaseHelper _dbHelper;

  EventLocalDataSource(this._dbHelper);

  // Get all events
  Future<List<Map<String, dynamic>>> getAllEvents({
    bool? upcomingOnly,
    bool? pastOnly,
    String? repeatRule,
  }) async {
    final db = await _dbHelper.database;
    
    String query = 'SELECT * FROM events WHERE 1=1';
    List<dynamic> args = [];
    
    if (repeatRule != null) {
      query += ' AND repeat_rule = ?';
      args.add(repeatRule);
    }
    
    final now = DateTime.now().toIso8601String();
    
    if (upcomingOnly == true) {
      query += ' AND target_at >= ?';
      args.add(now);
    } else if (pastOnly == true) {
      query += ' AND target_at < ?';
      args.add(now);
    }
    
    query += ' ORDER BY target_at ASC';
    
    return await db.rawQuery(query, args);
  }

  // Get event by ID
  Future<Map<String, dynamic>?> getEventById(String id) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'events',
      where: 'id = ?',
      whereArgs: [id],
    );
    
    if (maps.isEmpty) return null;
    return maps.first;
  }

  // Create event
  Future<Map<String, dynamic>> createEvent({
    required String id,
    required String title,
    required DateTime targetAt,
    String? repeatRule,
    String? note,
    String? color,
    String? icon,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) async {
    final db = await _dbHelper.database;
    
    await db.insert('events', {
      'id': id,
      'title': title,
      'target_at': targetAt.toIso8601String(),
      'repeat_rule': repeatRule ?? 'none',
      'note': note,
      'color': color,
      'icon': icon,
      'created_at': createdAt?.toIso8601String() ?? DateTime.now().toIso8601String(),
      'updated_at': updatedAt?.toIso8601String() ?? DateTime.now().toIso8601String(),
    });
    
    return (await getEventById(id))!;
  }

  // Update event
  Future<Map<String, dynamic>> updateEvent({
    required String id,
    String? title,
    DateTime? targetAt,
    String? repeatRule,
    String? note,
    String? color,
    String? icon,
  }) async {
    final db = await _dbHelper.database;
    
    final Map<String, dynamic> updates = {
      'updated_at': DateTime.now().toIso8601String(),
    };
    
    if (title != null) updates['title'] = title;
    if (targetAt != null) updates['target_at'] = targetAt.toIso8601String();
    if (repeatRule != null) updates['repeat_rule'] = repeatRule;
    if (note != null) updates['note'] = note;
    if (color != null) updates['color'] = color;
    if (icon != null) updates['icon'] = icon;
    
    await db.update(
      'events',
      updates,
      where: 'id = ?',
      whereArgs: [id],
    );
    
    return (await getEventById(id))!;
  }

  // Delete event
  Future<void> deleteEvent(String id) async {
    final db = await _dbHelper.database;
    await db.delete('events', where: 'id = ?', whereArgs: [id]);
  }

  // Clear all events
  Future<void> clearAllEvents() async {
    final db = await _dbHelper.database;
    await db.delete('events');
  }
}

