import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../bloc/event/event_bloc.dart';
import '../../domain/entities/event.dart';
import '../../data/datasources/event_remote_datasource.dart';
import '../../initializer/injection.dart';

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
  String? _imageUrl;
  File? _selectedImage;
  bool _isSubmitting = false;
  bool _isUploadingImage = false;
  final EventRemoteDataSource _eventRemoteDataSource = getIt<EventRemoteDataSource>();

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
    _imageUrl = widget.event?.imageUrl;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );

      if (image != null) {
        setState(() {
          _selectedImage = File(image.path);
          _imageUrl = null; // Clear old URL when new image is selected
        });
        // Tự động upload ảnh ngay sau khi chọn
        await _uploadImage();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            key: ValueKey('pick_image_error_${DateTime.now().millisecondsSinceEpoch}'),
            content: Text('Lỗi khi chọn ảnh: ${e.toString()}'),
            backgroundColor: Colors.red.shade400,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      }
    }
  }

  Future<void> _uploadImage() async {
    if (_selectedImage == null) return;

    setState(() {
      _isUploadingImage = true;
    });

    try {
      final uploadedUrl = await _eventRemoteDataSource.uploadImage(_selectedImage!.path);
      setState(() {
        _imageUrl = uploadedUrl;
        _selectedImage = null; // Clear selected image after upload
        _isUploadingImage = false;
      });
    } catch (e) {
      setState(() {
        _isUploadingImage = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            key: ValueKey('upload_image_error_${DateTime.now().millisecondsSinceEpoch}'),
            content: Text('Lỗi khi upload ảnh: ${e.toString()}'),
            backgroundColor: Colors.red.shade400,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      }
    }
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
        listenWhen: (previous, current) {
          // Only listen when we're actually submitting
          if (!_isSubmitting) return false;
          // Only listen to state changes that are relevant
          return current is EventLoaded || current is EventError;
        },
        listener: (context, state) {
          // Only show snackbar if form was actually submitted
          if (!_isSubmitting) return;
          
          if (state is EventLoaded) {
            _isSubmitting = false;
            // Pop immediately without showing snackbar
            // The EventListPage will handle showing success message
            if (mounted && Navigator.of(context).canPop()) {
              Navigator.of(context).pop(true); // Pass true to indicate success
            }
          } else if (state is EventError) {
            _isSubmitting = false;
            if (mounted) {
              // Hide any existing snackbar first
              ScaffoldMessenger.of(context).clearSnackBars();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  key: ValueKey('event_error_${DateTime.now().millisecondsSinceEpoch}'),
                  content: Text(state.message),
                  backgroundColor: Colors.red.shade400,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              );
            }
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
                        // Image Upload Section
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey[300]!),
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.grey[50],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Ảnh sự kiện',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 12),
                              // Display image
                              if (_imageUrl != null || _selectedImage != null)
                                Container(
                                  height: 200,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: Colors.grey[300]!),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: _selectedImage != null
                                        ? Image.file(
                                            _selectedImage!,
                                            fit: BoxFit.cover,
                                          )
                                        : Image.network(
                                            _imageUrl!,
                                            fit: BoxFit.cover,
                                            loadingBuilder: (context, child, loadingProgress) {
                                              if (loadingProgress == null) return child;
                                              return Center(
                                                child: CircularProgressIndicator(
                                                  value: loadingProgress.expectedTotalBytes != null
                                                      ? loadingProgress.cumulativeBytesLoaded /
                                                          loadingProgress.expectedTotalBytes!
                                                      : null,
                                                ),
                                              );
                                            },
                                            errorBuilder: (context, error, stackTrace) {
                                              return const Center(
                                                child: Icon(Icons.error, color: Colors.red),
                                              );
                                            },
                                          ),
                                  ),
                                ),
                              const SizedBox(height: 12),
                              // Buttons
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: _isUploadingImage
                                          ? null
                                          : () => _pickImage(ImageSource.gallery),
                                      icon: const Icon(Icons.photo_library),
                                      label: const Text('Chọn từ thư viện'),
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(vertical: 12),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: _isUploadingImage
                                          ? null
                                          : () => _pickImage(ImageSource.camera),
                                      icon: const Icon(Icons.camera_alt),
                                      label: const Text('Chụp ảnh'),
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(vertical: 12),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              if (_isUploadingImage) ...[
                                const SizedBox(height: 8),
                                const Center(
                                  child: CircularProgressIndicator(),
                                ),
                                const SizedBox(height: 4),
                                const Center(
                                  child: Text(
                                    'Đang upload ảnh...',
                                    style: TextStyle(fontSize: 12, color: Colors.grey),
                                  ),
                                ),
                              ],
                              if (_imageUrl != null && _selectedImage == null && !_isUploadingImage) ...[
                                const SizedBox(height: 8),
                                SizedBox(
                                  width: double.infinity,
                                  child: OutlinedButton.icon(
                                    onPressed: () {
                                      setState(() {
                                        _imageUrl = null;
                                        _selectedImage = null;
                                      });
                                    },
                                    icon: const Icon(Icons.delete),
                                    label: const Text('Xóa ảnh'),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.red,
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                    ),
                                  ),
                                ),
                              ],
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
                            onPressed: _isSubmitting || isLoading
                                ? null
                                : () {
                                    if (_formKey.currentState!.validate()) {
                                      if (_targetAt == null) {
                                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            key: ValueKey('no_datetime_${DateTime.now().millisecondsSinceEpoch}'),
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
                                      // Kiểm tra nếu đang upload ảnh thì chờ
                                      if (_isUploadingImage) {
                                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            key: ValueKey('uploading_${DateTime.now().millisecondsSinceEpoch}'),
                                            content: const Text('Vui lòng đợi ảnh upload xong'),
                                            backgroundColor: Colors.orange.shade400,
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
                                      
                                      // Sử dụng imageUrl (đã được upload tự động)
                                      String? finalImageUrl = _imageUrl;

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
                                            imageUrl: finalImageUrl,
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
                                            imageUrl: finalImageUrl,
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
