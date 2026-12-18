import 'package:freezed_annotation/freezed_annotation.dart';

part 'doctor.freezed.dart';

@freezed
abstract class Doctor with _$Doctor {
  const factory Doctor({
    required String id,
    required String name,
    required String specialty,
    required int availableSlots,
    @Default(false) bool isBooking,
  }) = _Doctor;
}
