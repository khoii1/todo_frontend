import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../bloc/event/event_bloc.dart';
import '../../domain/entities/event.dart';

class EventFormPage extends StatefulWidget {
  final Event? event;

  const EventFormPage({super.key, this.event});

  @override
  State<EventFormPage> createState() => _EventFormPageState();
}

class _EventFormPageState extends State<EventFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _noteController;
  DateTime? _targetAt;
  String _repeatRule = 'none';
  String? _color;
  String? _icon;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.event?.title ?? '');
    _noteController = TextEditingController(text: widget.event?.note ?? '');
    // DateTime.parse() from ISO string already converts to local timezone
    // So we can use it directly
    _targetAt = widget.event?.targetAt;
    _repeatRule = widget.event?.repeatRule ?? 'none';
    _color = widget.event?.color;
    _icon = widget.event?.icon;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _selectDateTime(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Ensure initialDate is not before firstDate
    DateTime initialDate;
    if (_targetAt != null) {
      final targetDateOnly = DateTime(
        _targetAt!.year,
        _targetAt!.month,
        _targetAt!.day,
      );
      // If target date is in the past, use today as initial date
      initialDate = targetDateOnly.isBefore(today) ? today : targetDateOnly;
    } else {
      initialDate = today;
    }

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: today,
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      // Use current time if no time was set, or use existing time if editing
      final TimeOfDay initialTime;
      if (_targetAt != null &&
          pickedDate.year == _targetAt!.year &&
          pickedDate.month == _targetAt!.month &&
          pickedDate.day == _targetAt!.day) {
        // Same date, keep existing time
        initialTime = TimeOfDay.fromDateTime(_targetAt!);
      } else {
        // New date, use current time
        initialTime = TimeOfDay.now();
      }

      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: initialTime,
      );
      if (pickedTime != null) {
        setState(() {
          // Create DateTime in local timezone (not UTC)
          // This preserves the exact date and time the user selected
          _targetAt = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.event != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing ? 'Chỉnh sửa sự kiện' : 'Sự kiện mới',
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
                Colors.purple.shade600,
                Colors.purple.shade700,
              ],
            ),
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: const TextStyle(color: Colors.white),
      ),
      body: BlocListener<EventBloc, EventState>(
        listener: (context, state) {
          // Only show snackbar if form was actually submitted
          if (!_isSubmitting) return;
          
          if (state is EventLoaded) {
            _isSubmitting = false;
            // Show success message before popping
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(isEditing ? 'Cập nhật sự kiện thành công' : 'Tạo sự kiện thành công'),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
            // Pop after a short delay to show the message
            Future.delayed(const Duration(milliseconds: 300), () {
              if (mounted) {
                Navigator.of(context).pop();
              }
            });
          } else if (state is EventError) {
            _isSubmitting = false;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red.shade400,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          }
        },
        child: BlocBuilder<EventBloc, EventState>(
          builder: (context, state) {
            // Show loading overlay when creating/updating
            final isLoading = state is EventLoading;
            
            return Stack(
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextFormField(
                          controller: _titleController,
                          decoration: InputDecoration(
                            labelText: 'Tiêu đề',
                            hintText: 'Nhập tiêu đề sự kiện',
                            prefixIcon: const Icon(Icons.title_outlined),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            filled: true,
                            fillColor: Colors.grey[50],
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Vui lòng nhập tiêu đề';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: _noteController,
                          decoration: InputDecoration(
                            labelText: 'Ghi chú',
                            hintText: 'Thêm ghi chú cho sự kiện (tùy chọn)',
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
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Ngày và giờ',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _targetAt != null
                                          ? DateFormat(
                                              'dd/MM/yyyy HH:mm',
                                            ).format(_targetAt!)
                                          : 'Chưa chọn',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: _targetAt != null
                                            ? Colors.black87
                                            : Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.calendar_today_outlined),
                                onPressed: () => _selectDateTime(context),
                                style: IconButton.styleFrom(
                                  backgroundColor: Colors.purple[50],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        DropdownButtonFormField<String>(
                          value: _repeatRule,
                          decoration: InputDecoration(
                            labelText: 'Lặp lại',
                            prefixIcon: const Icon(Icons.repeat_outlined),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            filled: true,
                            fillColor: Colors.grey[50],
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'none',
                              child: Text('Không lặp lại'),
                            ),
                            DropdownMenuItem(value: 'daily', child: Text('Hàng ngày')),
                            DropdownMenuItem(value: 'weekly', child: Text('Hàng tuần')),
                            DropdownMenuItem(
                              value: 'monthly',
                              child: Text('Hàng tháng'),
                            ),
                            DropdownMenuItem(value: 'yearly', child: Text('Hàng năm')),
                          ],
                          onChanged: (value) {
                            setState(() {
                              _repeatRule = value ?? 'none';
                            });
                          },
                        ),
                        const SizedBox(height: 32),
                        Container(
                          height: 56,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.purple.shade600,
                                Colors.purple.shade700,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.purple.withOpacity(0.4),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                if (_targetAt == null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: const Text('Vui lòng chọn ngày và giờ'),
                                      backgroundColor: Colors.red.shade400,
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  );
                                  return;
                                }
                                setState(() {
                                  _isSubmitting = true;
                                });
                                if (isEditing) {
                                  context.read<EventBloc>().add(
                                    UpdateEvent(
                                      id: widget.event!.id,
                                      title: _titleController.text.trim(),
                                      targetAt: _targetAt,
                                      repeatRule: _repeatRule,
                                      note: _noteController.text.trim().isEmpty
                                          ? null
                                          : _noteController.text.trim(),
                                      color: _color,
                                      icon: _icon,
                                    ),
                                  );
                                } else {
                                  context.read<EventBloc>().add(
                                    CreateEvent(
                                      title: _titleController.text.trim(),
                                      targetAt: _targetAt!,
                                      repeatRule: _repeatRule,
                                      note: _noteController.text.trim().isEmpty
                                          ? null
                                          : _noteController.text.trim(),
                                      color: _color,
                                      icon: _icon,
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
                ),
                if (isLoading)
                  Container(
                    color: Colors.black.withOpacity(0.3),
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
