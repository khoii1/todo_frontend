import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../bloc/transaction/transaction_bloc.dart';
import '../bloc/expense_category/expense_category_bloc.dart';
import '../bloc/budget/budget_bloc.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/entities/expense_category.dart';

class TransactionFormPage extends StatefulWidget {
  final Transaction? transaction;

  const TransactionFormPage({super.key, this.transaction});

  @override
  State<TransactionFormPage> createState() => _TransactionFormPageState();
}

class _TransactionFormPageState extends State<TransactionFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _amountController;
  late final TextEditingController _noteController;
  late String _type;
  String? _categoryId;
  DateTime? _occurredAt;
  List<ExpenseCategory> _categories = [];
  bool _initialCategorySet = false;

  @override
  void initState() {
    super.initState();
    _type = widget.transaction?.type ?? 'expense';
    _amountController = TextEditingController(
      text: widget.transaction?.amount.toString() ?? '',
    );
    _noteController = TextEditingController(
      text: widget.transaction?.note ?? '',
    );
    _categoryId = widget.transaction?.category?.id;
    // Normalize to UTC to avoid timezone issues
    if (widget.transaction?.occurredAt != null) {
      final occurredAt = widget.transaction!.occurredAt;
      _occurredAt = DateTime.utc(
        occurredAt.year,
        occurredAt.month,
        occurredAt.day,
      );
    } else {
      final now = DateTime.now();
      _occurredAt = DateTime.utc(now.year, now.month, now.day);
    }

    // Load categories
    context.read<ExpenseCategoryBloc>().add(LoadCategories(type: _type));
  }

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    // Ensure initialDate is not before firstDate
    DateTime initialDate;
    if (_occurredAt != null) {
      final occurredAtOnly = DateTime(
        _occurredAt!.year,
        _occurredAt!.month,
        _occurredAt!.day,
      );
      // If date is in the past, use today as initial date
      initialDate = occurredAtOnly.isBefore(today) ? today : occurredAtOnly;
    } else {
      initialDate = today;
    }
    
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      // Normalize to UTC to avoid timezone issues
      // Create a new DateTime with the selected date at midnight UTC
      final normalizedDate = DateTime.utc(
        picked.year,
        picked.month,
        picked.day,
      );
      
      // Check if the date actually changed (compare dates, not DateTime objects)
      final currentDateOnly = _occurredAt != null
          ? DateTime(_occurredAt!.year, _occurredAt!.month, _occurredAt!.day)
          : null;
      final pickedDateOnly = DateTime(picked.year, picked.month, picked.day);
      
      if (currentDateOnly == null ||
          currentDateOnly.year != pickedDateOnly.year ||
          currentDateOnly.month != pickedDateOnly.month ||
          currentDateOnly.day != pickedDateOnly.day) {
        setState(() {
          _occurredAt = normalizedDate;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.transaction != null;

    return PopScope(
      canPop: true,
      onPopInvoked: (didPop) {
        // Handle back button press safely
        if (!didPop && Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing ? 'Chỉnh sửa giao dịch' : 'Giao dịch mới',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.blue.shade600,
                Colors.blue.shade700,
              ],
            ),
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: const TextStyle(color: Colors.white),
      ),
      body: BlocListener<TransactionBloc, TransactionState>(
        listener: (context, state) {
          if (state is TransactionLoaded) {
            // Reload budget data to update spent amounts
            context.read<BudgetBloc>().add(const LoadBudgetsWithStatus());
            // Use maybePop to safely pop only if there's a route to pop
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            }
          } else if (state is TransactionError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: BlocBuilder<ExpenseCategoryBloc, ExpenseCategoryState>(
          builder: (context, categoryState) {
            // Get categories from state
            List<ExpenseCategory> categories = [];
            bool isLoading = false;
            if (categoryState is ExpenseCategoryLoading) {
              isLoading = true;
              // Keep existing categories while loading
              categories = _categories;
            } else if (categoryState is ExpenseCategoryLoaded) {
              categories = categoryState.categories;
              // Update local variable for reference
              _categories = categories;
              
              // Validate that the selected categoryId exists in the loaded categories
              // This ensures the dropdown shows the correct value when editing
              if (_categoryId != null && !_initialCategorySet) {
                final categoryExists = categories.any((c) => c.id == _categoryId);
                if (!categoryExists) {
                  // Category not found in current type, reset to null
                  _categoryId = null;
                }
                _initialCategorySet = true;
              }
            } else if (categoryState is ExpenseCategoryError) {
              // Keep existing categories on error
              categories = _categories;
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'income', label: Text('Thu nhập')),
                        ButtonSegment(value: 'expense', label: Text('Chi tiêu')),
                      ],
                      selected: {_type},
                      onSelectionChanged: (Set<String> newSelection) {
                        setState(() {
                          _type = newSelection.first;
                          _categoryId = null;
                        });
                        context.read<ExpenseCategoryBloc>().add(
                              LoadCategories(type: _type),
                            );
                      },
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _amountController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: 'Số tiền',
                        hintText: 'Nhập số tiền',
                        prefixIcon: const Icon(Icons.attach_money_outlined),
                        suffixText: 'đ',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey[50],
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Vui lòng nhập số tiền';
                        }
                        if (double.tryParse(value) == null) {
                          return 'Vui lòng nhập số hợp lệ';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    DropdownButtonFormField<String>(
                      value: _categoryId,
                      decoration: InputDecoration(
                        labelText: 'Danh mục',
                        hintText: isLoading
                            ? 'Đang tải danh mục...'
                            : categories.isEmpty
                                ? 'Chưa có danh mục'
                                : 'Chọn danh mục (tùy chọn)',
                        prefixIcon: isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: Padding(
                                  padding: EdgeInsets.all(12.0),
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                ),
                              )
                            : const Icon(Icons.category_outlined),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey[50],
                      ),
                      items: categories.isEmpty
                          ? [
                              const DropdownMenuItem<String>(
                                value: null,
                                child: Text('Chưa có danh mục'),
                                enabled: false,
                              ),
                            ]
                          : [
                              // Add null option to allow clearing selection
                              const DropdownMenuItem<String>(
                                value: null,
                                child: Text('Không chọn'),
                              ),
                              ...categories.map((category) {
                                return DropdownMenuItem(
                                  value: category.id,
                                  child: Text(category.name),
                                );
                              }),
                            ],
                      onChanged: isLoading || categories.isEmpty
                          ? null
                          : (value) {
                              setState(() {
                                _categoryId = value;
                              });
                            },
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _noteController,
                      decoration: InputDecoration(
                        labelText: 'Ghi chú',
                        hintText: 'Thêm ghi chú (tùy chọn)',
                        prefixIcon: const Icon(Icons.note_outlined),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey[50],
                      ),
                      maxLines: 3,
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[300]!),
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.grey[50],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Ngày giao dịch',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _occurredAt != null
                                    ? DateFormat('dd/MM/yyyy').format(_occurredAt!)
                                    : 'Chưa chọn ngày',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: _occurredAt != null
                                      ? Colors.black87
                                      : Colors.grey,
                                ),
                              ),
                            ],
                          ),
                          IconButton(
                            icon: const Icon(Icons.calendar_today_outlined),
                            onPressed: () => _selectDate(context),
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.blue[50],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    Container(
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.blue.shade600,
                            Colors.blue.shade700,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.4),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            if (isEditing) {
                              context.read<TransactionBloc>().add(
                                    UpdateTransaction(
                                      id: widget.transaction!.id,
                                      categoryId: _categoryId,
                                      type: _type,
                                      amount: double.parse(_amountController.text),
                                      note: _noteController.text.trim().isEmpty
                                          ? null
                                          : _noteController.text.trim(),
                                      occurredAt: _occurredAt,
                                    ),
                                  );
                            } else {
                              context.read<TransactionBloc>().add(
                                    CreateTransaction(
                                      categoryId: _categoryId,
                                      type: _type,
                                      amount: double.parse(_amountController.text),
                                      note: _noteController.text.trim().isEmpty
                                          ? null
                                          : _noteController.text.trim(),
                                      occurredAt: _occurredAt,
                                    ),
                                  );
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(
                          isEditing ? 'Cập nhật' : 'Tạo mới',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      ),
    );
  }
}

