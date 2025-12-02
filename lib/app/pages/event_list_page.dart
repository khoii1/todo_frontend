import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../bloc/event/event_bloc.dart';
import '../../domain/entities/event.dart';
import '../../shared/widgets/add_button.dart';
import 'event_form_page.dart';

class EventListPage extends StatefulWidget {
  const EventListPage({super.key});

  @override
  State<EventListPage> createState() => _EventListPageState();
}

class _EventListPageState extends State<EventListPage> {
  @override
  void initState() {
    super.initState();
    // Load ALL events immediately when page is initialized (no filter)
    // This ensures all events (both upcoming and past) are loaded
    // The UI will automatically categorize them into "Sắp tới" and "Đã qua"
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<EventBloc>().add(
          const LoadEventsWithCountdown(),
        );
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EventBloc, EventState>(
        builder: (context, state) {
        if (state is EventLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is EventError) {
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
                      context.read<EventBloc>().add(
                        const LoadEventsWithCountdown(),
                      );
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

        if (state is EventLoaded) {
          final events = state.events;
          final now = DateTime.now();
          
          // Phân loại events: upcoming nếu targetAt > now, past nếu targetAt <= now
          final upcoming = events
              .where((e) => e.targetAt.isAfter(now))
              .toList();
          final past = events
              .where((e) => !e.targetAt.isAfter(now))
              .toList();

          return Scaffold(
            body: RefreshIndicator(
              onRefresh: () async {
                context.read<EventBloc>().add(const LoadEventsWithCountdown());
              },
              child: CustomScrollView(
                slivers: [
                  SliverAppBar(
                    expandedHeight: 120.0,
                    floating: false,
                    pinned: true,
                    elevation: 0,
                    backgroundColor: const Color(0xFF7C3AED),
                    flexibleSpace: FlexibleSpaceBar(
                      title: const Text(
                        'Sự kiện',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      centerTitle: false,
                      titlePadding: const EdgeInsets.only(
                        left: 16,
                        bottom: 16,
                      ),
                      background: Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF7C3AED),
                              Color(0xFF8B5CF6),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: AddButton(
                      label: 'Thêm sự kiện mới',
                      icon: Icons.celebration_rounded,
                      primaryColor: const Color(0xFF7C3AED),
                      secondaryColor: const Color(0xFF8B5CF6),
                      onPressed: () async {
                        final result = await Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const EventFormPage(),
                          ),
                        );
                        // Reload events when returning from form page
                        if (mounted) {
                          context.read<EventBloc>().add(
                            const LoadEventsWithCountdown(),
                          );
                          // Show success message if event was created/updated
                          // Wait for navigation to complete before showing snackbar
                          if (result == true) {
                            await Future.delayed(const Duration(milliseconds: 100));
                            if (mounted) {
                              ScaffoldMessenger.of(context).clearSnackBars();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  key: ValueKey('event_list_success_${DateTime.now().millisecondsSinceEpoch}'),
                                  content: const Text('Tạo sự kiện thành công'),
                                  backgroundColor: Colors.green,
                                  behavior: SnackBarBehavior.floating,
                                  shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(10)),
                                  ),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            }
                          }
                        }
                      },
                    ),
                  ),
                if (upcoming.isNotEmpty) ...[
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                      child: Row(
                        children: [
                          Icon(
                            Icons.upcoming_outlined,
                            size: 20,
                            color: Colors.purple[700],
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Sắp tới (${upcoming.length})',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey[800],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final event = upcoming[index];
                      return _EventItem(event: event);
                    }, childCount: upcoming.length),
                  ),
                ],
                if (past.isNotEmpty) ...[
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                      child: Row(
                        children: [
                          Icon(
                            Icons.history,
                            size: 20,
                            color: Colors.grey[600],
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Đã qua (${past.length})',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey[800],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final event = past[index];
                      return _EventItem(event: event);
                    }, childCount: past.length),
                  ),
                ],
                if (events.isEmpty)
                  SliverFillRemaining(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.event_outlined,
                            size: 80,
                            color: Colors.grey[300],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Chưa có sự kiện nào',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Nhấn nút "Thêm sự kiện mới" để bắt đầu',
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

        return const Center(child: Text('No data'));
      },
    );
  }
}

class _EventItem extends StatelessWidget {
  final Event event;

  const _EventItem({required this.event});

  // Calculate countdown based on local time
  EventCountdown _calculateCountdown() {
    final now = DateTime.now();
    final target = event.targetAt;
    final diff = target.difference(now);

    if (diff.isNegative || diff.inSeconds <= 0) {
      return const EventCountdown(
        isPassed: true,
        days: 0,
        hours: 0,
        minutes: 0,
        seconds: 0,
        totalSeconds: 0,
      );
    }

    final days = diff.inDays;
    final hours = diff.inHours % 24;
    final minutes = diff.inMinutes % 60;
    final seconds = diff.inSeconds % 60;

    return EventCountdown(
      isPassed: false,
      days: days,
      hours: hours,
      minutes: minutes,
      seconds: seconds,
      totalSeconds: diff.inSeconds,
    );
  }

  String _formatCountdown(EventCountdown countdown) {
    if (countdown.days > 0) {
      return 'Còn ${countdown.days} ngày ${countdown.hours} giờ';
    } else if (countdown.hours > 0) {
      return 'Còn ${countdown.hours} giờ ${countdown.minutes} phút';
    } else if (countdown.minutes > 0) {
      return 'Còn ${countdown.minutes} phút';
    } else {
      return 'Còn ${countdown.seconds} giây';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isUpcoming = event.targetAt.isAfter(DateTime.now());
    final countdown = _calculateCountdown();

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 3,
      shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () async {
          final result = await Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => EventFormPage(event: event)),
          );
          // Reload events when returning from edit form
          if (context.mounted) {
            context.read<EventBloc>().add(
              const LoadEventsWithCountdown(),
            );
            // Show success message if event was updated
            // Wait for navigation to complete before showing snackbar
            if (result == true) {
              await Future.delayed(const Duration(milliseconds: 100));
              if (context.mounted) {
                ScaffoldMessenger.of(context).clearSnackBars();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    key: ValueKey('event_list_update_success_${DateTime.now().millisecondsSinceEpoch}'),
                    content: const Text('Cập nhật sự kiện thành công'),
                    backgroundColor: Colors.green,
                    behavior: SnackBarBehavior.floating,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            }
          }
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.white,
                (event.color != null
                        ? Color(
                            int.parse(event.color!.replaceFirst('#', '0xFF')),
                          )
                        : Colors.purple)
                    .withOpacity(0.05),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                // Image or Icon
                if (event.imageUrl != null && event.imageUrl!.isNotEmpty)
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.network(
                        event.imageUrl!,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            color: Colors.grey[200],
                            child: Center(
                              child: CircularProgressIndicator(
                                value: loadingProgress.expectedTotalBytes != null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                    : null,
                                strokeWidth: 2,
                              ),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  (event.color != null
                                          ? Color(
                                              int.parse(
                                                event.color!.replaceFirst('#', '0xFF'),
                                              ),
                                            )
                                          : Colors.purple)
                                      .withOpacity(0.3),
                                  (event.color != null
                                          ? Color(
                                              int.parse(
                                                event.color!.replaceFirst('#', '0xFF'),
                                              ),
                                            )
                                          : Colors.purple)
                                      .withOpacity(0.1),
                                ],
                              ),
                            ),
                            child: Icon(
                              Icons.broken_image,
                              color: event.color != null
                                  ? Color(
                                      int.parse(
                                        event.color!.replaceFirst('#', '0xFF'),
                                      ),
                                    )
                                  : Colors.purple,
                            ),
                          );
                        },
                      ),
                    ),
                  )
                else
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          (event.color != null
                                  ? Color(
                                      int.parse(
                                        event.color!.replaceFirst('#', '0xFF'),
                                      ),
                                    )
                                  : Colors.purple)
                              .withOpacity(0.3),
                          (event.color != null
                                  ? Color(
                                      int.parse(
                                        event.color!.replaceFirst('#', '0xFF'),
                                      ),
                                    )
                                  : Colors.purple)
                              .withOpacity(0.1),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: (event.color != null
                                  ? Color(
                                      int.parse(
                                        event.color!.replaceFirst('#', '0xFF'),
                                      ),
                                    )
                                  : Colors.purple)
                              .withOpacity(0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: event.icon != null
                        ? Center(
                            child: Text(
                              event.icon!,
                              style: TextStyle(
                                fontSize: 20,
                                color: event.color != null
                                    ? Color(
                                        int.parse(
                                          event.color!.replaceFirst('#', '0xFF'),
                                        ),
                                      )
                                    : Colors.purple,
                              ),
                            ),
                          )
                        : Icon(
                            Icons.event,
                            color: event.color != null
                                ? Color(
                                    int.parse(
                                      event.color!.replaceFirst('#', '0xFF'),
                                    ),
                                  )
                                : Colors.purple,
                          ),
                  ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 14,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          DateFormat('dd/MM/yyyy HH:mm').format(event.targetAt),
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    if (event.note != null && event.note!.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        event.note!,
                        style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    if (isUpcoming && !countdown.isPassed) ...[
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue[50],
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          _formatCountdown(countdown),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.blue[700],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
                Container(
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
                            'Xóa sự kiện',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          content: const Text(
                            'Bạn có chắc chắn muốn xóa sự kiện này?',
                          ),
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
                                context.read<EventBloc>().add(
                                  DeleteEvent(event.id),
                                );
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
