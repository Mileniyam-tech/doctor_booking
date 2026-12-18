import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../repositories/mock_booking_repository.dart';

part 'booking_bloc.freezed.dart';
part 'booking_event.dart';
part 'booking_state.dart';

typedef _SearchKey = (String query, bool availableOnly);

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  BookingBloc({
    required this._repository,
    this._debounceDuration = const Duration(milliseconds: 300),
  }) : super(const BookingState()) {
    on<_Started>(_onStarted);
    on<_SearchQueryChanged>(_onSearchQueryChanged);
    on<_AvailableOnlyToggled>(_onAvailableOnlyToggled);
    on<_SearchTriggered>(_onSearchTriggered);
    on<_BookSlotRequested>(_onBookSlotRequested);
    on<_SlotUpdated>(_onSlotUpdated);
  }

  final BookingRepository _repository;
  final Duration _debounceDuration;

  Timer? _debounceTimer;
  StreamSubscription<SlotUpdate>? _slotUpdatesSubscription;

  final Map<_SearchKey, List<Doctor>> _cache = {};
  final Map<_SearchKey, Future<List<Doctor>>> _inFlightSearches = {};

  int _latestSearchId = 0;
  int _failureNonce = 0;

  Future<void> _onStarted(
    _Started event,
    Emitter<BookingState> emit,
  ) async {
    await _slotUpdatesSubscription?.cancel();
    _slotUpdatesSubscription = _repository.watchSlotUpdates().listen(
      (update) {
        if (!isClosed) {
          add(BookingEvent.slotUpdated(update));
        }
      },
    );

    await _executeSearch(
      query: state.query,
      availableOnly: state.availableOnly,
      emit: emit,
    );
  }

  void _onSearchQueryChanged(
    _SearchQueryChanged event,
    Emitter<BookingState> emit,
  ) {
    emit(state.copyWith(query: event.query));
    _debounceTimer?.cancel();
    _debounceTimer = Timer(_debounceDuration, () {
      if (!isClosed) {
        add(
          BookingEvent.searchTriggered(
            query: state.query,
            availableOnly: state.availableOnly,
          ),
        );
      }
    });
  }

  Future<void> _onAvailableOnlyToggled(
    _AvailableOnlyToggled event,
    Emitter<BookingState> emit,
  ) async {
    _debounceTimer?.cancel();
    emit(state.copyWith(availableOnly: event.availableOnly));

    await _executeSearch(
      query: state.query,
      availableOnly: event.availableOnly,
      emit: emit,
    );
  }

  Future<void> _onSearchTriggered(
    _SearchTriggered event,
    Emitter<BookingState> emit,
  ) async {
    await _executeSearch(
      query: event.query,
      availableOnly: event.availableOnly,
      emit: emit,
    );
  }

  Future<void> _executeSearch({
    required String query,
    required bool availableOnly,
    required Emitter<BookingState> emit,
  }) async {
    final searchId = ++_latestSearchId;
    final key = (query.trim().toLowerCase(), availableOnly);

    final cached = _cache[key];
    if (cached != null) {
      // Emit cached list immediately while quietly fetching fresh numbers.
      emit(
        state.copyWith(
          doctors: cached,
          isLoading: false,
          isRefreshing: true,
          searchError: null,
        ),
      );
    } else {
      emit(
        state.copyWith(
          isLoading: true,
          isRefreshing: false,
          searchError: null,
        ),
      );
    }

    // Reuse active Future if the exact same search is already running.
    final existingFuture = _inFlightSearches[key];
    final Future<List<Doctor>> searchFuture;
    if (existingFuture != null) {
      searchFuture = existingFuture;
    } else {
      final createdFuture = _repository.search(
        key.$1,
        availableOnly: key.$2,
      );
      _inFlightSearches[key] = createdFuture;
      searchFuture = createdFuture;
    }

    try {
      final results = await searchFuture;
      _cache[key] = results;

      // Never let a slow older search overwrite a newer search.
      if (searchId != _latestSearchId) {
        return;
      }

      emit(
        state.copyWith(
          doctors: results,
          isLoading: false,
          isRefreshing: false,
          searchError: null,
        ),
      );
    } catch (e) {
      if (searchId != _latestSearchId) {
        return;
      }
      emit(
        state.copyWith(
          isLoading: false,
          isRefreshing: false,
          searchError: e.toString(),
        ),
      );
    } finally {
      if (identical(_inFlightSearches[key], searchFuture)) {
        _inFlightSearches.remove(key);
      }
    }
  }

  Future<void> _onBookSlotRequested(
    _BookSlotRequested event,
    Emitter<BookingState> emit,
  ) async {
    final index = state.doctors.indexWhere((d) => d.id == event.doctorId);
    if (index == -1) return;

    final target = state.doctors[index];
    if (target.availableSlots <= 0 || target.isBooking) return;

    // Optimistically reduce slot count by 1 and disable button while saving.
    final optimisticDoctors = List<Doctor>.from(state.doctors);
    optimisticDoctors[index] = target.copyWith(
      availableSlots: target.availableSlots - 1,
      isBooking: true,
    );
    emit(state.copyWith(doctors: optimisticDoctors));

    try {
      await _repository.bookSlot(event.doctorId);

      final updatedDoctors = List<Doctor>.from(state.doctors);
      final currentIndex = updatedDoctors.indexWhere(
        (d) => d.id == event.doctorId,
      );
      if (currentIndex != -1) {
        updatedDoctors[currentIndex] = updatedDoctors[currentIndex].copyWith(
          isBooking: false,
        );
        emit(state.copyWith(doctors: updatedDoctors));
      }
      _updateCachedDoctorSlot(event.doctorId, (d) {
        return d.availableSlots > 0
            ? d.copyWith(availableSlots: d.availableSlots - 1)
            : d;
      });
    } catch (e) {
      // Rollback the optimistic 1-slot decrement and notify listener.
      final rolledBackDoctors = List<Doctor>.from(state.doctors);
      final currentIndex = rolledBackDoctors.indexWhere(
        (d) => d.id == event.doctorId,
      );
      if (currentIndex != -1) {
        final current = rolledBackDoctors[currentIndex];
        rolledBackDoctors[currentIndex] = current.copyWith(
          availableSlots: current.availableSlots + 1,
          isBooking: false,
        );
      }

      final message = e is BookingException
          ? e.message
          : 'Booking failed. Please try again.';

      emit(
        state.copyWith(
          doctors: rolledBackDoctors,
          lastBookingFailure: BookingFailure(
            doctorId: event.doctorId,
            message: message,
            nonce: ++_failureNonce,
          ),
        ),
      );
    }
  }

  void _onSlotUpdated(
    _SlotUpdated event,
    Emitter<BookingState> emit,
  ) {
    final update = event.update;
    _updateCachedDoctorSlot(
      update.doctorId,
      (d) => d.copyWith(availableSlots: update.newSlotCount),
    );

    final index = state.doctors.indexWhere((d) => d.id == update.doctorId);
    if (index == -1) return;

    final updatedDoctors = List<Doctor>.from(state.doctors);
    if (state.availableOnly && update.newSlotCount <= 0) {
      updatedDoctors.removeAt(index);
    } else {
      updatedDoctors[index] = updatedDoctors[index].copyWith(
        availableSlots: update.newSlotCount,
      );
    }

    emit(state.copyWith(doctors: updatedDoctors));
  }

  void _updateCachedDoctorSlot(
    String doctorId,
    Doctor Function(Doctor) transform,
  ) {
    for (final entry in _cache.entries.toList()) {
      final list = entry.value;
      final idx = list.indexWhere((d) => d.id == doctorId);
      if (idx == -1) continue;

      final updatedList = List<Doctor>.from(list);
      final updatedDoctor = transform(updatedList[idx]);
      final availableOnly = entry.key.$2;
      if (availableOnly && updatedDoctor.availableSlots <= 0) {
        updatedList.removeAt(idx);
      } else {
        updatedList[idx] = updatedDoctor;
      }
      _cache[entry.key] = updatedList;
    }
  }

  @override
  Future<void> close() async {
    _debounceTimer?.cancel();
    await _slotUpdatesSubscription?.cancel();
    return super.close();
  }
}
