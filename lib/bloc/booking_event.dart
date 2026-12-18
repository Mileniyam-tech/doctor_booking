part of 'booking_bloc.dart';

@freezed
sealed class BookingEvent with _$BookingEvent {
  const factory BookingEvent.started() = _Started;

  const factory BookingEvent.searchQueryChanged(String query) =
      _SearchQueryChanged;

  const factory BookingEvent.availableOnlyToggled(bool availableOnly) =
      _AvailableOnlyToggled;

  const factory BookingEvent.searchTriggered({
    required String query,
    required bool availableOnly,
  }) = _SearchTriggered;

  const factory BookingEvent.bookSlotRequested(String doctorId) =
      _BookSlotRequested;

  const factory BookingEvent.slotUpdated(SlotUpdate update) = _SlotUpdated;
}
