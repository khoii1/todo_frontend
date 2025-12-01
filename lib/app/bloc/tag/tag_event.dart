part of 'tag_bloc.dart';

abstract class TagEvent extends Equatable {
  const TagEvent();

  @override
  List<Object?> get props => [];
}

class LoadTags extends TagEvent {
  const LoadTags();
}

class CreateTag extends TagEvent {
  final String name;

  const CreateTag(this.name);

  @override
  List<Object?> get props => [name];
}

class UpdateTag extends TagEvent {
  final String id;
  final String name;

  const UpdateTag({required this.id, required this.name});

  @override
  List<Object?> get props => [id, name];
}

class DeleteTag extends TagEvent {
  final String id;

  const DeleteTag(this.id);

  @override
  List<Object?> get props => [id];
}

