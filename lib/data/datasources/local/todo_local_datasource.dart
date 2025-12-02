import 'database_helper.dart';

class TodoLocalDataSource {
  final DatabaseHelper _dbHelper;

  TodoLocalDataSource(this._dbHelper);

  // Get all todos
  Future<List<Map<String, dynamic>>> getAllTodos({
    bool? isCompleted,
    String? tagId,
    DateTime? dateFrom,
    DateTime? dateTo,
    int? priority,
  }) async {
    final db = await _dbHelper.database;
    
    String query = '''
      SELECT DISTINCT t.* 
      FROM todos t
      LEFT JOIN todo_tags tt ON t.id = tt.todo_id
      WHERE 1=1
    ''';
    
    List<dynamic> args = [];
    
    if (isCompleted != null) {
      query += ' AND t.is_completed = ?';
      args.add(isCompleted ? 1 : 0);
    }
    
    if (tagId != null) {
      query += ' AND tt.tag_id = ?';
      args.add(tagId);
    }
    
    if (dateFrom != null) {
      query += ' AND t.due_date >= ?';
      args.add(dateFrom.toIso8601String());
    }
    
    if (dateTo != null) {
      query += ' AND t.due_date <= ?';
      args.add(dateTo.toIso8601String());
    }
    
    if (priority != null) {
      query += ' AND t.priority = ?';
      args.add(priority);
    }
    
    query += ' ORDER BY t.created_at DESC';
    
    final List<Map<String, dynamic>> todos = await db.rawQuery(query, args);
    
    // Load tags for each todo
    for (var todo in todos) {
      final tags = await getTagsForTodo(todo['id'] as String);
      todo['tags'] = tags;
    }
    
    return todos;
  }

  // Get todo by ID
  Future<Map<String, dynamic>?> getTodoById(String id) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'todos',
      where: 'id = ?',
      whereArgs: [id],
    );
    
    if (maps.isEmpty) return null;
    
    final todo = maps.first;
    final tags = await getTagsForTodo(id);
    todo['tags'] = tags;
    
    return todo;
  }

  // Get tags for a todo
  Future<List<Map<String, dynamic>>> getTagsForTodo(String todoId) async {
    final db = await _dbHelper.database;
    return await db.rawQuery('''
      SELECT t.* FROM tags t
      INNER JOIN todo_tags tt ON t.id = tt.tag_id
      WHERE tt.todo_id = ?
    ''', [todoId]);
  }

  // Create todo
  Future<Map<String, dynamic>> createTodo({
    required String id,
    required String title,
    String? note,
    int? priority,
    DateTime? dueDate,
    List<String>? tagIds,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) async {
    final db = await _dbHelper.database;
    
    await db.insert('todos', {
      'id': id,
      'title': title,
      'note': note,
      'is_completed': 0,
      'priority': priority ?? 1,
      'due_date': dueDate?.toIso8601String(),
      'created_at': createdAt?.toIso8601String() ?? DateTime.now().toIso8601String(),
      'updated_at': updatedAt?.toIso8601String() ?? DateTime.now().toIso8601String(),
    });
    
    // Insert tags if provided
    if (tagIds != null && tagIds.isNotEmpty) {
      for (final tagId in tagIds) {
        await db.insert('todo_tags', {
          'todo_id': id,
          'tag_id': tagId,
        });
      }
    }
    
    return (await getTodoById(id))!;
  }

  // Update todo
  Future<Map<String, dynamic>> updateTodo({
    required String id,
    String? title,
    String? note,
    int? priority,
    DateTime? dueDate,
    bool? isCompleted,
    List<String>? tagIds,
  }) async {
    final db = await _dbHelper.database;
    
    final Map<String, dynamic> updates = {
      'updated_at': DateTime.now().toIso8601String(),
    };
    
    if (title != null) updates['title'] = title;
    if (note != null) updates['note'] = note;
    if (priority != null) updates['priority'] = priority;
    if (dueDate != null) {
      updates['due_date'] = dueDate.toIso8601String();
    } else if (dueDate == null && updates.containsKey('due_date')) {
      updates['due_date'] = null;
    }
    if (isCompleted != null) updates['is_completed'] = isCompleted ? 1 : 0;
    
    await db.update(
      'todos',
      updates,
      where: 'id = ?',
      whereArgs: [id],
    );
    
    // Update tags if provided
    if (tagIds != null) {
      // Delete existing tags
      await db.delete('todo_tags', where: 'todo_id = ?', whereArgs: [id]);
      // Insert new tags
      for (final tagId in tagIds) {
        await db.insert('todo_tags', {
          'todo_id': id,
          'tag_id': tagId,
        });
      }
    }
    
    return (await getTodoById(id))!;
  }

  // Delete todo
  Future<void> deleteTodo(String id) async {
    final db = await _dbHelper.database;
    await db.delete('todos', where: 'id = ?', whereArgs: [id]);
    // Tags will be deleted automatically due to CASCADE
  }

  // Clear all todos
  Future<void> clearAllTodos() async {
    final db = await _dbHelper.database;
    await db.delete('todos');
  }
}

