import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/tag.dart';
import '../../../domain/repositories/tag_repository.dart';
import '../../../initializer/injection.dart';

part 'tag_event.dart';
part 'tag_state.dart';

class TagBloc extends Bloc<TagEvent, TagState> {
  final TagRepository _tagRepository = getIt<TagRepository>();

  TagBloc() : super(TagInitial()) {
    on<LoadTags>(_onLoadTags);
    on<CreateTag>(_onCreateTag);
    on<UpdateTag>(_onUpdateTag);
    on<DeleteTag>(_onDeleteTag);
  }

  Future<void> _onLoadTags(
    LoadTags event,
    Emitter<TagState> emit,
  ) async {
    emit(TagLoading());
    final result = await _tagRepository.getAllTags();
    result.fold(
      (error) => emit(TagError(error)),
      (tags) => emit(TagLoaded(tags)),
    );
  }

  Future<void> _onCreateTag(
    CreateTag event,
    Emitter<TagState> emit,
  ) async {
    if (state is TagLoaded) {
      final currentState = state as TagLoaded;
      emit(TagLoading());
      final result = await _tagRepository.createTag(name: event.name);
      result.fold(
        (error) => emit(TagError(error)),
        (tag) => emit(TagLoaded([...currentState.tags, tag])),
      );
    }
  }

  Future<void> _onUpdateTag(
    UpdateTag event,
    Emitter<TagState> emit,
  ) async {
    if (state is TagLoaded) {
      final currentState = state as TagLoaded;
      emit(TagLoading());
      final result = await _tagRepository.updateTag(
        id: event.id,
        name: event.name,
      );
      result.fold(
        (error) => emit(TagError(error)),
        (updatedTag) {
          final updatedTags = currentState.tags.map((tag) {
            return tag.id == updatedTag.id ? updatedTag : tag;
          }).toList();
          emit(TagLoaded(updatedTags));
        },
      );
    }
  }

  Future<void> _onDeleteTag(
    DeleteTag event,
    Emitter<TagState> emit,
  ) async {
    if (state is TagLoaded) {
      final currentState = state as TagLoaded;
      emit(TagLoading());
      final result = await _tagRepository.deleteTag(event.id);
      result.fold(
        (error) => emit(TagError(error)),
        (_) {
          final updatedTags = currentState.tags
              .where((tag) => tag.id != event.id)
              .toList();
          emit(TagLoaded(updatedTags));
        },
      );
    }
  }
}

