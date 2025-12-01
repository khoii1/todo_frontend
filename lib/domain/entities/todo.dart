import 'package:freezed_annotation/freezed_annotation.dart';
import 'tag.dart';

part 'todo.freezed.dart';
part 'todo.g.dart';

@freezed
class Todo with _$Todo {
  const factory Todo({
    required String id,
    required String title,
    String? note,
    @JsonKey(name: 'is_completed') @Default(false) bool isCompleted,
    @Default(1) int priority, // 0: low, 1: medium, 2: high
    @JsonKey(name: 'due_date') DateTime? dueDate,
    @Default([]) List<Tag> tags,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _Todo;

  factory Todo.fromJson(Map<String, dynamic> json) => _$TodoFromJson(json);
}

