import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:doctor_booking/bloc/booking_bloc.dart';
import 'package:doctor_booking/repositories/mock_booking_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockBookingRepository extends Mock implements BookingRepository {}

void main() {
  late _MockBookingRepository repository;

  const drAarav = Doctor(
    id: '1',
    name: 'Dr. Aarav Sharma',
    specialty: 'Cardiology',
    availableSlots: 4,
  );

  const drPriya = Doctor(
    id: '2',
    name: 'Dr. Priya Nair',
    specialty: 'Dermatology',
    availableSlots: 2,
  );

  setUp(() {
    repository = _MockBookingRepository();
    when(() => repository.watchSlotUpdates()).thenAnswer(
      (_) => const Stream<SlotUpdate>.empty(),
    );
  });

  group('BookingBloc', () {
    test(
      'slow old search response does not overwrite a newer search',
      () async {
        final slowOldCompleter = Completer<List<Doctor>>();
        final fastNewCompleter = Completer<List<Doctor>>();

        when(() => repository.search('', availableOnly: false))
            .thenAnswer((_) async => [drAarav, drPriya]);
        when(() => repository.search('cardio', availableOnly: false))
            .thenAnswer((_) => slowOldCompleter.future);
        when(() => repository.search('derm', availableOnly: false))
            .thenAnswer((_) => fastNewCompleter.future);

        final bloc = BookingBloc(
          repository: repository,
          debounceDuration: const Duration(milliseconds: 20),
        );

        bloc.add(const BookingEvent.started());
        await Future<void>.delayed(const Duration(milliseconds: 20));

        // Trigger the older slow search.
        bloc.add(const BookingEvent.searchQueryChanged('cardio'));
        await Future<void>.delayed(const Duration(milliseconds: 35));

        // Trigger the newer fast search while the old one is still in flight.
        bloc.add(const BookingEvent.searchQueryChanged('derm'));
        await Future<void>.delayed(const Duration(milliseconds: 35));

        // Newer search finishes first.
        fastNewCompleter.complete([drPriya]);
        await Future<void>.delayed(const Duration(milliseconds: 20));
        expect(bloc.state.doctors, [drPriya]);
        expect(bloc.state.isLoading, isFalse);

        // Older slow search finishes later — must NOT overwrite newer results.
        slowOldCompleter.complete([drAarav]);
        await Future<void>.delayed(const Duration(milliseconds: 20));
        expect(bloc.state.doctors, [drPriya]);
        expect(bloc.state.query, 'derm');

        await bloc.close();
      },
    );

    blocTest<BookingBloc, BookingState>(
      'rolls back doctor slot count and emits failure when bookSlot() fails',
      build: () {
        when(() => repository.search('', availableOnly: false))
            .thenAnswer((_) async => [drAarav]);
        when(() => repository.bookSlot('1')).thenAnswer((_) async {
          await Future<void>.delayed(const Duration(milliseconds: 10));
          throw BookingException('Booking failed. Please try again.');
        });
        return BookingBloc(repository: repository);
      },
      act: (bloc) async {
        bloc.add(const BookingEvent.started());
        await Future<void>.delayed(const Duration(milliseconds: 20));
        bloc.add(const BookingEvent.bookSlotRequested('1'));
        await Future<void>.delayed(const Duration(milliseconds: 40));
      },
      expect: () => [
        // Initial load
        const BookingState(isLoading: true),
        const BookingState(doctors: [drAarav], isLoading: false),
        // Optimistic decrement & disabled button
        BookingState(
          doctors: [drAarav.copyWith(availableSlots: 3, isBooking: true)],
        ),
        // Rollback on failure
        const BookingState(
          doctors: [drAarav],
          lastBookingFailure: BookingFailure(
            doctorId: '1',
            message: 'Booking failed. Please try again.',
            nonce: 1,
          ),
        ),
      ],
    );
  });
}
