import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/transaction/transaction_bloc.dart';
import '../../domain/entities/transaction_statistics.dart';
import '../../shared/widgets/pie_chart_widget.dart';
import '../../shared/widgets/pie_chart_painter.dart';

class TransactionStatisticsPage extends StatefulWidget {
  const TransactionStatisticsPage({super.key});

  @override
  State<TransactionStatisticsPage> createState() =>
      _TransactionStatisticsPageState();
}

class _TransactionStatisticsPageState extends State<TransactionStatisticsPage> {
  DateTime? _dateFrom;
  DateTime? _dateTo;
  bool _hasLoadedInitialData = false;

  @override
  void initState() {
    super.initState();
    // Load statistics khi khởi tạo - chỉ một lần
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_hasLoadedInitialData) {
        _hasLoadedInitialData = true;
        context.read<TransactionBloc>().add(
          LoadStatisticsByCategory(dateFrom: _dateFrom, dateTo: _dateTo),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Thống kê chi tiêu',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.date_range),
            onPressed: _showDateRangePicker,
            tooltip: 'Chọn khoảng thời gian',
          ),
        ],
      ),
      body: BlocBuilder<TransactionBloc, TransactionState>(
        builder: (context, state) {
          if (state is TransactionLoading ||
              state is TransactionCategoryStatisticsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is TransactionError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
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
                        context.read<TransactionBloc>().add(
                          LoadStatisticsByCategory(
                            dateFrom: _dateFrom,
                            dateTo: _dateTo,
                          ),
                        );
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Thử lại'),
                    ),
                  ],
                ),
              ),
            );
          }

          // Hiển thị category statistics với pie chart
          if (state is TransactionCategoryStatisticsLoaded) {
            final categoryStats = state.categoryStatistics;
            final statistics = state.statistics;

            return RefreshIndicator(
              onRefresh: () async {
                context.read<TransactionBloc>().add(
                  LoadStatisticsByCategory(
                    dateFrom: _dateFrom,
                    dateTo: _dateTo,
                  ),
                );
              },
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Hiển thị tổng quan
                    if (statistics != null) _buildSummaryCards(statistics),
                    const SizedBox(height: 32),

                    // Biểu đồ tròn cho category statistics
                    if (categoryStats.isNotEmpty) ...[
                      Center(
                        child: Text(
                          'Chi tiêu theo danh mục',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[800],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Center(child: _buildPieChart(categoryStats)),
                      const SizedBox(height: 32),
                    ],

                    // Danh sách chi tiết
                    if (categoryStats.isNotEmpty) ...[
                      Text(
                        'Chi tiết',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[800],
                        ),
                      ),
                      const SizedBox(height: 16),
                      ...categoryStats.map((stat) => _buildCategoryCard(stat)),
                    ],

                    if (categoryStats.isEmpty)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32.0),
                          child: Column(
                            children: [
                              Icon(
                                Icons.pie_chart_outline,
                                size: 80,
                                color: Colors.grey[300],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Chưa có dữ liệu thống kê',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Hãy thêm giao dịch chi tiêu để xem thống kê',
                                style: TextStyle(color: Colors.grey[500]),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }

          // Nếu state là TransactionLoaded hoặc TransactionInitial và chưa load, load statistics
          if ((state is TransactionLoaded || state is TransactionInitial) &&
              !_hasLoadedInitialData) {
            _hasLoadedInitialData = true;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                context.read<TransactionBloc>().add(
                  LoadStatisticsByCategory(
                    dateFrom: _dateFrom,
                    dateTo: _dateTo,
                  ),
                );
              }
            });
            return const Center(child: CircularProgressIndicator());
          }

          // Nếu đang loading
          if (state is TransactionCategoryStatisticsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // Fallback: hiển thị loading
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Widget _buildSummaryCards(TransactionStatistics statistics) {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: _SummaryCard(
            title: 'Thu nhập',
            amount: statistics.income.total,
            count: statistics.income.count,
            color: Colors.green,
            icon: Icons.trending_up,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 1,
          child: _SummaryCard(
            title: 'Chi tiêu',
            amount: statistics.expense.total,
            count: statistics.expense.count,
            color: Colors.red,
            icon: Icons.trending_down,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 1,
          child: _SummaryCard(
            title: 'Còn lại',
            amount: statistics.balance,
            count: null,
            color: statistics.balance >= 0 ? Colors.blue : Colors.orange,
            icon: Icons.account_balance_wallet,
          ),
        ),
      ],
    );
  }

  Widget _buildPieChart(List<CategoryStatistics> categoryStats) {
    // Tạo danh sách màu sắc
    final colors = [
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.red,
      Colors.teal,
      Colors.pink,
      Colors.amber,
      Colors.indigo,
      Colors.cyan,
    ];

    // Tạo segments cho pie chart
    final segments = categoryStats.asMap().entries.map((entry) {
      final index = entry.key;
      final stat = entry.value;
      return PieChartSegment(
        value: stat.total,
        color: colors[index % colors.length],
        label: null, // Không hiển thị label trên biểu đồ
      );
    }).toList();

    // Tạo legend
    final legend = categoryStats.asMap().entries.map((entry) {
      final index = entry.key;
      final stat = entry.value;
      final percentage =
          (stat.total /
              categoryStats.fold<double>(0.0, (sum, s) => sum + s.total)) *
          100;
      return LegendItem(
        color: colors[index % colors.length],
        label: stat.categoryName,
        value: '${percentage.toStringAsFixed(1)}%',
      );
    }).toList();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: PieChartWidget(
        segments: segments,
        size: 250,
        showLabels: false,
        legend: legend,
      ),
    );
  }

  Widget _buildCategoryCard(CategoryStatistics stat) {
    final currentState = context.read<TransactionBloc>().state;
    double totalExpense = 0.0;
    if (currentState is TransactionCategoryStatisticsLoaded) {
      totalExpense = currentState.categoryStatistics.fold<double>(
        0.0,
        (sum, s) => sum + s.total,
      );
    }
    final percentage = totalExpense > 0
        ? (stat.total / totalExpense) * 100
        : 0.0;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: _getCategoryColor(stat.categoryName),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stat.categoryName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${stat.count} giao dịch',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${stat.total.toStringAsFixed(0)} đ',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                Text(
                  '${percentage.toStringAsFixed(1)}%',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(String categoryName) {
    final colors = [
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.red,
      Colors.teal,
      Colors.pink,
      Colors.amber,
      Colors.indigo,
      Colors.cyan,
    ];
    return colors[categoryName.hashCode.abs() % colors.length];
  }

  Future<void> _showDateRangePicker() async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      initialDateRange: _dateFrom != null && _dateTo != null
          ? DateTimeRange(start: _dateFrom!, end: _dateTo!)
          : null,
    );
    if (picked != null) {
      setState(() {
        _dateFrom = picked.start;
        _dateTo = picked.end;
      });
      context.read<TransactionBloc>().add(
        LoadStatisticsByCategory(dateFrom: _dateFrom, dateTo: _dateTo),
      );
    }
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final double amount;
  final int? count;
  final Color color;
  final IconData icon;

  const _SummaryCard({
    required this.title,
    required this.amount,
    this.count,
    required this.color,
    required this.icon,
  });

  String _formatAmount(double amount) {
    if (amount >= 1000000) {
      return '${(amount / 1000000).toStringAsFixed(1)}M đ';
    } else if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(0)}K đ';
    }
    return '${amount.toStringAsFixed(0)} đ';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 120),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withOpacity(0.1), color.withOpacity(0.05)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 18),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[700],
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          LayoutBuilder(
            builder: (context, constraints) {
              return SizedBox(
                width: constraints.maxWidth,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    _formatAmount(amount),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
              );
            },
          ),
          if (count != null) ...[
            const SizedBox(height: 6),
            Text(
              '$count giao dịch',
              style: TextStyle(fontSize: 11, color: Colors.grey[600]),
            ),
          ],
        ],
      ),
    );
  }
}
