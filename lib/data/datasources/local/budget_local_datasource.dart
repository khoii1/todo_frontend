import 'database_helper.dart';

class BudgetLocalDataSource {
  final DatabaseHelper _dbHelper;

  BudgetLocalDataSource(this._dbHelper);

  // Get all budgets
  Future<List<Map<String, dynamic>>> getAllBudgets({
    String? categoryId,
    bool? activeOnly,
  }) async {
    final db = await _dbHelper.database;
    
    String query = 'SELECT * FROM budgets WHERE 1=1';
    List<dynamic> args = [];
    
    if (categoryId != null) {
      query += ' AND category_id = ?';
      args.add(categoryId);
    }
    
    if (activeOnly == true) {
      final now = DateTime.now().toIso8601String();
      query += ' AND period_start <= ? AND period_end >= ?';
      args.add(now);
      args.add(now);
    }
    
    query += ' ORDER BY period_start DESC';
    
    final List<Map<String, dynamic>> budgets = await db.rawQuery(query, args);
    
    // Load category for each budget
    for (var budget in budgets) {
      if (budget['category_id'] != null) {
        final category = await _getCategoryById(budget['category_id'] as String);
        budget['category'] = category;
      }
    }
    
    return budgets;
  }

  // Get budget by ID
  Future<Map<String, dynamic>?> getBudgetById(String id) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'budgets',
      where: 'id = ?',
      whereArgs: [id],
    );
    
    if (maps.isEmpty) return null;
    
    final budget = maps.first;
    if (budget['category_id'] != null) {
      final category = await _getCategoryById(budget['category_id'] as String);
      budget['category'] = category;
    }
    
    return budget;
  }

  // Get category by ID
  Future<Map<String, dynamic>?> _getCategoryById(String id) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'expense_categories',
      where: 'id = ?',
      whereArgs: [id],
    );
    
    if (maps.isEmpty) return null;
    return maps.first;
  }

  // Create budget
  Future<Map<String, dynamic>> createBudget({
    required String id,
    required String categoryId,
    required DateTime periodStart,
    required DateTime periodEnd,
    required double limitAmount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) async {
    final db = await _dbHelper.database;
    
    await db.insert('budgets', {
      'id': id,
      'category_id': categoryId,
      'period_start': periodStart.toIso8601String(),
      'period_end': periodEnd.toIso8601String(),
      'limit_amount': limitAmount,
      'created_at': createdAt?.toIso8601String() ?? DateTime.now().toIso8601String(),
      'updated_at': updatedAt?.toIso8601String() ?? DateTime.now().toIso8601String(),
    });
    
    return (await getBudgetById(id))!;
  }

  // Update budget
  Future<Map<String, dynamic>> updateBudget({
    required String id,
    DateTime? periodStart,
    DateTime? periodEnd,
    double? limitAmount,
  }) async {
    final db = await _dbHelper.database;
    
    final Map<String, dynamic> updates = {
      'updated_at': DateTime.now().toIso8601String(),
    };
    
    if (periodStart != null) updates['period_start'] = periodStart.toIso8601String();
    if (periodEnd != null) updates['period_end'] = periodEnd.toIso8601String();
    if (limitAmount != null) updates['limit_amount'] = limitAmount;
    
    await db.update(
      'budgets',
      updates,
      where: 'id = ?',
      whereArgs: [id],
    );
    
    return (await getBudgetById(id))!;
  }

  // Delete budget
  Future<void> deleteBudget(String id) async {
    final db = await _dbHelper.database;
    await db.delete('budgets', where: 'id = ?', whereArgs: [id]);
  }

  // Clear all budgets
  Future<void> clearAllBudgets() async {
    final db = await _dbHelper.database;
    await db.delete('budgets');
  }
}

