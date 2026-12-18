part of 'booking_bloc.dart';

@freezed
abstract class BookingFailure with _$BookingFailure {
  const factory BookingFailure({
    required String doctorId,
    required String message,
    required int nonce,
  }) = _BookingFailure;
}

@freezed
abstract class BookingState with _$BookingState {
  const factory BookingState({
    @Default('') String query,
    @Default(false) bool availableOnly,
    @Default(<Doctor>[]) List<Doctor> doctors,
    @Default(false) bool isLoading,
    @Default(false) bool isRefreshing,
    BookingFailure? lastBookingFailure,
    String? searchError,
  }) = _BookingState;
}
