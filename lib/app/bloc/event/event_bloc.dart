import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/event.dart';
import '../../../domain/repositories/event_repository.dart';
import '../../../initializer/injection.dart';

part 'event_event.dart';
part 'event_state.dart';

class EventBloc extends Bloc<EventEvent, EventState> {
  final EventRepository _eventRepository = getIt<EventRepository>();

  EventBloc() : super(EventInitial()) {
    on<LoadEvents>(_onLoadEvents);
    on<LoadEventsWithCountdown>(_onLoadEventsWithCountdown);
    on<CreateEvent>(_onCreateEvent);
    on<UpdateEvent>(_onUpdateEvent);
    on<DeleteEvent>(_onDeleteEvent);
  }

  Future<void> _onLoadEvents(
    LoadEvents event,
    Emitter<EventState> emit,
  ) async {
    emit(EventLoading());
    final result = await _eventRepository.getAllEvents(
      upcomingOnly: event.upcomingOnly,
      pastOnly: event.pastOnly,
      repeatRule: event.repeatRule,
    );
    result.fold(
      (error) => emit(EventError(error)),
      (events) => emit(EventLoaded(events)),
    );
  }

  Future<void> _onLoadEventsWithCountdown(
    LoadEventsWithCountdown event,
    Emitter<EventState> emit,
  ) async {
    emit(EventLoading());
    final result = await _eventRepository.getAllEventsWithCountdown(
      upcomingOnly: event.upcomingOnly,
      pastOnly: event.pastOnly,
      repeatRule: event.repeatRule,
    );
    result.fold(
      (error) => emit(EventError(error)),
      (events) => emit(EventLoaded(events)),
    );
  }

  Future<void> _onCreateEvent(
    CreateEvent event,
    Emitter<EventState> emit,
  ) async {
    try {
      // Save current state to preserve filters
      final previousState = state;
      emit(EventLoading());
      final result = await _eventRepository.createEvent(
        title: event.title,
        targetAt: event.targetAt,
        repeatRule: event.repeatRule,
        note: event.note,
        color: event.color,
        icon: event.icon,
        imageUrl: event.imageUrl,
      );
      result.fold(
        (error) => emit(EventError(error)),
        (newEvent) {
          // If previous state was EventLoaded, add new event to the list
          // This allows the form page to pop immediately
          // The EventListPage will reload when returning to ensure sync
          if (previousState is EventLoaded) {
            emit(EventLoaded([...previousState.events, newEvent]));
          } else {
            // If no previous state, just emit with the new event
            emit(EventLoaded([newEvent]));
          }
        },
      );
    } catch (e) {
      emit(EventError(e.toString()));
    }
  }

  Future<void> _onUpdateEvent(
    UpdateEvent event,
    Emitter<EventState> emit,
  ) async {
    try {
      if (state is EventLoaded) {
        final currentState = state as EventLoaded;
        emit(EventLoading());
        final result = await _eventRepository.updateEvent(
          id: event.id,
          title: event.title,
          targetAt: event.targetAt,
          repeatRule: event.repeatRule,
          note: event.note,
          color: event.color,
          icon: event.icon,
          imageUrl: event.imageUrl,
        );
        result.fold(
          (error) => emit(EventError(error)),
          (updatedEvent) {
            final updatedEvents = currentState.events.map((e) {
              return e.id == updatedEvent.id ? updatedEvent : e;
            }).toList();
            emit(EventLoaded(updatedEvents));
          },
        );
      }
    } catch (e) {
      emit(EventError(e.toString()));
    }
  }

  Future<void> _onDeleteEvent(
    DeleteEvent event,
    Emitter<EventState> emit,
  ) async {
    try {
      if (state is EventLoaded) {
        final currentState = state as EventLoaded;
        emit(EventLoading());
        final result = await _eventRepository.deleteEvent(event.id);
        result.fold(
          (error) => emit(EventError(error)),
          (_) {
            final updatedEvents = currentState.events
                .where((e) => e.id != event.id)
                .toList();
            emit(EventLoaded(updatedEvents));
          },
        );
      }
    } catch (e) {
      emit(EventError(e.toString()));
    }
  }

}

