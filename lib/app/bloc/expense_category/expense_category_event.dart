part of 'expense_category_bloc.dart';

abstract class ExpenseCategoryEvent extends Equatable {
  const ExpenseCategoryEvent();

  @override
  List<Object?> get props => [];
}

class LoadCategories extends ExpenseCategoryEvent {
  final String? type;

  const LoadCategories({this.type});

  @override
  List<Object?> get props => [type];
}

class CreateCategory extends ExpenseCategoryEvent {
  final String name;
  final String type;
  final String? icon;
  final String? color;

  const CreateCategory({
    required this.name,
    required this.type,
    this.icon,
    this.color,
  });

  @override
  List<Object?> get props => [name, type, icon, color];
}

class UpdateCategory extends ExpenseCategoryEvent {
  final String id;
  final String? name;
  final String? icon;
  final String? color;

  const UpdateCategory({
    required this.id,
    this.name,
    this.icon,
    this.color,
  });

  @override
  List<Object?> get props => [id, name, icon, color];
}

class DeleteCategory extends ExpenseCategoryEvent {
  final String id;

  const DeleteCategory(this.id);

  @override
  List<Object?> get props => [id];
}

