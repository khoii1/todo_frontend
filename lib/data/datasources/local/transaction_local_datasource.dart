import 'database_helper.dart';

class TransactionLocalDataSource {
  final DatabaseHelper _dbHelper;

  TransactionLocalDataSource(this._dbHelper);

  // Get all transactions
  Future<List<Map<String, dynamic>>> getAllTransactions({
    String? type,
    String? categoryId,
    DateTime? dateFrom,
    DateTime? dateTo,
  }) async {
    final db = await _dbHelper.database;
    
    String query = 'SELECT * FROM transactions WHERE 1=1';
    List<dynamic> args = [];
    
    if (type != null) {
      query += ' AND type = ?';
      args.add(type);
    }
    
    if (categoryId != null) {
      query += ' AND category_id = ?';
      args.add(categoryId);
    }
    
    if (dateFrom != null) {
      query += ' AND occurred_at >= ?';
      args.add(dateFrom.toIso8601String());
    }
    
    if (dateTo != null) {
      query += ' AND occurred_at <= ?';
      args.add(dateTo.toIso8601String());
    }
    
    query += ' ORDER BY occurred_at DESC';
    
    final List<Map<String, dynamic>> transactions = await db.rawQuery(query, args);
    
    // Load category for each transaction
    for (var transaction in transactions) {
      if (transaction['category_id'] != null) {
        final category = await _getCategoryById(transaction['category_id'] as String);
        transaction['category'] = category;
      }
    }
    
    return transactions;
  }

  // Get transaction by ID
  Future<Map<String, dynamic>?> getTransactionById(String id) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'transactions',
      where: 'id = ?',
      whereArgs: [id],
    );
    
    if (maps.isEmpty) return null;
    
    final transaction = maps.first;
    if (transaction['category_id'] != null) {
      final category = await _getCategoryById(transaction['category_id'] as String);
      transaction['category'] = category;
    }
    
    return transaction;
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

  // Create transaction
  Future<Map<String, dynamic>> createTransaction({
    required String id,
    required String type,
    required double amount,
    String? note,
    DateTime? occurredAt,
    String? categoryId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) async {
    final db = await _dbHelper.database;
    
    await db.insert('transactions', {
      'id': id,
      'type': type,
      'amount': amount,
      'note': note,
      'occurred_at': occurredAt?.toIso8601String() ?? DateTime.now().toIso8601String(),
      'category_id': categoryId,
      'created_at': createdAt?.toIso8601String() ?? DateTime.now().toIso8601String(),
      'updated_at': updatedAt?.toIso8601String() ?? DateTime.now().toIso8601String(),
    });
    
    return (await getTransactionById(id))!;
  }

  // Update transaction
  Future<Map<String, dynamic>> updateTransaction({
    required String id,
    String? type,
    double? amount,
    String? note,
    DateTime? occurredAt,
    String? categoryId,
  }) async {
    final db = await _dbHelper.database;
    
    final Map<String, dynamic> updates = {
      'updated_at': DateTime.now().toIso8601String(),
    };
    
    if (type != null) updates['type'] = type;
    if (amount != null) updates['amount'] = amount;
    if (note != null) updates['note'] = note;
    if (occurredAt != null) updates['occurred_at'] = occurredAt.toIso8601String();
    if (categoryId != null) {
      updates['category_id'] = categoryId;
    } else if (categoryId == null && updates.containsKey('category_id')) {
      updates['category_id'] = null;
    }
    
    await db.update(
      'transactions',
      updates,
      where: 'id = ?',
      whereArgs: [id],
    );
    
    return (await getTransactionById(id))!;
  }

  // Delete transaction
  Future<void> deleteTransaction(String id) async {
    final db = await _dbHelper.database;
    await db.delete('transactions', where: 'id = ?', whereArgs: [id]);
  }

  // Clear all transactions
  Future<void> clearAllTransactions() async {
    final db = await _dbHelper.database;
    await db.delete('transactions');
  }
}

