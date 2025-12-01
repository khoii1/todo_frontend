import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/expense_category/expense_category_bloc.dart';
import '../../domain/entities/expense_category.dart';

class ExpenseCategoryListPage extends StatefulWidget {
  const ExpenseCategoryListPage({super.key});

  @override
  State<ExpenseCategoryListPage> createState() => _ExpenseCategoryListPageState();
}

class _ExpenseCategoryListPageState extends State<ExpenseCategoryListPage> {
  String? _selectedType;

  @override
  void initState() {
    super.initState();
    context.read<ExpenseCategoryBloc>().add(const LoadCategories());
  }

  void _showAddCategoryDialog(BuildContext context) {
    final nameController = TextEditingController();
    String? type = 'expense';

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Text('Thêm danh mục'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Tên danh mục',
                  hintText: 'Nhập tên danh mục',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                autofocus: true,
              ),
              const SizedBox(height: 16),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'income', label: Text('Thu nhập')),
                  ButtonSegment(value: 'expense', label: Text('Chi tiêu')),
                ],
                selected: {type!},
                onSelectionChanged: (Set<String> newSelection) {
                  setDialogState(() {
                    type = newSelection.first;
                  });
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Hủy'),
            ),
            TextButton(
              onPressed: () {
                if (nameController.text.trim().isNotEmpty) {
                  context.read<ExpenseCategoryBloc>().add(
                        CreateCategory(
                          name: nameController.text.trim(),
                          type: type!,
                        ),
                      );
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Thêm'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpenseCategoryBloc, ExpenseCategoryState>(
      builder: (context, state) {
        if (state is ExpenseCategoryLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is ExpenseCategoryError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red[300],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Có lỗi xảy ra',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    state.message,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () {
                      context.read<ExpenseCategoryBloc>().add(const LoadCategories());
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Thử lại'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        if (state is ExpenseCategoryLoaded) {
          final categories = state.categories;
          final filtered = _selectedType == null
              ? categories
              : categories.where((c) => c.type == _selectedType).toList();
          final income = filtered.where((c) => c.type == 'income').toList();
          final expenses = filtered.where((c) => c.type == 'expense').toList();

          return Scaffold(
            body: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: DropdownButtonFormField<String>(
                    value: _selectedType,
                    decoration: InputDecoration(
                      labelText: 'Lọc theo loại',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: Colors.grey[50],
                    ),
                    items: const [
                      DropdownMenuItem(value: null, child: Text('Tất cả')),
                      DropdownMenuItem(value: 'income', child: Text('Thu nhập')),
                      DropdownMenuItem(value: 'expense', child: Text('Chi tiêu')),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _selectedType = value;
                      });
                    },
                  ),
                ),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      context.read<ExpenseCategoryBloc>().add(LoadCategories(type: _selectedType));
                    },
                    child: ListView(
                      children: [
                        if (income.isNotEmpty) ...[
                          _buildSectionHeader('Thu nhập', Colors.green),
                          ...income.map((c) => _CategoryItem(category: c)),
                        ],
                        if (expenses.isNotEmpty) ...[
                          _buildSectionHeader('Chi tiêu', Colors.red),
                          ...expenses.map((c) => _CategoryItem(category: c)),
                        ],
                        if (filtered.isEmpty)
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.all(32.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.category_outlined,
                                    size: 80,
                                    color: Colors.grey[300],
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'Chưa có danh mục nào',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Nhấn nút + để thêm danh mục mới',
                                    style: TextStyle(
                                      color: Colors.grey[500],
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            floatingActionButton: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.green.shade600,
                    Colors.green.shade700,
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: FloatingActionButton(
                onPressed: () => _showAddCategoryDialog(context),
                backgroundColor: Colors.transparent,
                elevation: 0,
                child: const Icon(Icons.add, color: Colors.white, size: 28),
              ),
            ),
          );
        }

        return const Center(child: Text('No data'));
      },
    );
  }

  Widget _buildSectionHeader(String title, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      margin: const EdgeInsets.only(top: 8),
      color: color.withOpacity(0.1),
      child: Row(
        children: [
          Icon(
            title == 'Thu nhập' ? Icons.trending_up : Icons.trending_down,
            color: color,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final ExpenseCategory category;

  const _CategoryItem({required this.category});

  @override
  Widget build(BuildContext context) {
    final isIncome = category.type == 'income';
    final color = isIncome ? Colors.green : Colors.red;
    
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 3,
      shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white,
              color.withOpacity(0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: ListTile(
          leading: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  color.withOpacity(0.3),
                  color.withOpacity(0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              isIncome ? Icons.trending_up : Icons.trending_down,
              color: color,
              size: 24,
            ),
          ),
        title: Text(
          category.name,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          isIncome ? 'Thu nhập' : 'Chi tiêu',
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w500,
          ),
        ),
          trailing: Container(
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: IconButton(
              icon: Icon(Icons.delete_outline, color: Colors.red.shade600),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    title: const Text(
                      'Xóa danh mục',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    content: Text('Bạn có chắc chắn muốn xóa danh mục "${category.name}"?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(
                          'Hủy',
                          style: TextStyle(color: Colors.grey.shade700),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          context.read<ExpenseCategoryBloc>().add(DeleteCategory(category.id));
                          Navigator.of(context).pop();
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.red,
                        ),
                        child: const Text(
                          'Xóa',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

