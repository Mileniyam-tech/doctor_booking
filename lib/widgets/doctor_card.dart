import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/booking_bloc.dart';
import '../models/doctor.dart';

class DoctorCard extends StatelessWidget {
  const DoctorCard({
    super.key,
    required this.doctorId,
  });

  final String doctorId;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<BookingBloc, BookingState, Doctor?>(
      selector: (state) {
        for (final doctor in state.doctors) {
          if (doctor.id == doctorId) {
            return doctor;
          }
        }
        return null;
      },
      builder: (context, doctor) {
        if (doctor == null) {
          return const SizedBox.shrink();
        }

        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;
        final canBook = doctor.availableSlots > 0 && !doctor.isBooking;

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(
              color: colorScheme.outlineVariant.withValues(alpha: 0.6),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: colorScheme.primaryContainer,
                  child: Icon(
                    Icons.medical_services_outlined,
                    color: colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doctor.name,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        doctor.specialty,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 6),
                      _SlotsBadge(slotsLeft: doctor.availableSlots),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton(
                  onPressed: canBook
                      ? () {
                          context.read<BookingBloc>().add(
                                BookingEvent.bookSlotRequested(doctor.id),
                              );
                        }
                      : null,
                  child: doctor.isBooking
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Book Slot'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SlotsBadge extends StatelessWidget {
  const _SlotsBadge({required this.slotsLeft});

  final int slotsLeft;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final hasSlots = slotsLeft > 0;
    final bgColor = hasSlots
        ? Colors.green.withValues(alpha: 0.12)
        : colorScheme.errorContainer.withValues(alpha: 0.5);
    final fgColor = hasSlots ? Colors.green.shade800 : colorScheme.error;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        hasSlots
            ? '$slotsLeft ${slotsLeft == 1 ? 'slot' : 'slots'} left'
            : 'No slots left',
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: fgColor,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
