import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/booking_bloc.dart';
import '../widgets/doctor_card.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<BookingBloc, BookingState>(
      listenWhen: (previous, current) =>
          previous.lastBookingFailure != current.lastBookingFailure &&
          current.lastBookingFailure != null,
      listener: (context, state) {
        final failure = state.lastBookingFailure;
        if (failure == null) return;

        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(failure.message),
              behavior: SnackBarBehavior.floating,
              action: SnackBarAction(
                label: 'Retry',
                onPressed: () {
                  context.read<BookingBloc>().add(
                        BookingEvent.bookSlotRequested(failure.doctorId),
                      );
                },
              ),
            ),
          );
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Book a Doctor'),
          centerTitle: false,
        ),
        body: Column(
          children: [
            _SearchAndFilterBar(controller: _searchController),
            const _LoadingIndicatorBar(),
            Expanded(
              child: BlocSelector<BookingBloc, BookingState, _DoctorListSnapshot>(
                selector: (state) => _DoctorListSnapshot(
                  doctorIds: state.doctors.map((d) => d.id).toList(),
                  isLoading: state.isLoading,
                  searchError: state.searchError,
                ),
                builder: (context, snapshot) {
                  if (snapshot.isLoading && snapshot.doctorIds.isEmpty) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (snapshot.searchError != null &&
                      snapshot.doctorIds.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          'Failed to load doctors: ${snapshot.searchError}',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  }

                  if (snapshot.doctorIds.isEmpty) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text(
                          'No matching doctors found.',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.only(top: 4, bottom: 24),
                    itemCount: snapshot.doctorIds.length,
                    itemBuilder: (context, index) {
                      final doctorId = snapshot.doctorIds[index];
                      return DoctorCard(
                        key: ValueKey(doctorId),
                        doctorId: doctorId,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchAndFilterBar extends StatelessWidget {
  const _SearchAndFilterBar({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: (value) {
                context.read<BookingBloc>().add(
                      BookingEvent.searchQueryChanged(value),
                    );
              },
              decoration: InputDecoration(
                hintText: 'Search doctor or specialty...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: controller,
                  builder: (context, value, _) {
                    if (value.text.isEmpty) return const SizedBox.shrink();
                    return IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        controller.clear();
                        context.read<BookingBloc>().add(
                              const BookingEvent.searchQueryChanged(''),
                            );
                      },
                    );
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          BlocSelector<BookingBloc, BookingState, bool>(
            selector: (state) => state.availableOnly,
            builder: (context, availableOnly) {
              return FilterChip(
                label: const Text('Available Only'),
                selected: availableOnly,
                onSelected: (selected) {
                  context.read<BookingBloc>().add(
                        BookingEvent.availableOnlyToggled(selected),
                      );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _LoadingIndicatorBar extends StatelessWidget {
  const _LoadingIndicatorBar();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<BookingBloc, BookingState, bool>(
      selector: (state) => state.isLoading || state.isRefreshing,
      builder: (context, isBusy) {
        if (!isBusy) return const SizedBox(height: 2);
        return const LinearProgressIndicator(minHeight: 2);
      },
    );
  }
}

class _DoctorListSnapshot {
  const _DoctorListSnapshot({
    required this.doctorIds,
    required this.isLoading,
    required this.searchError,
  });

  final List<String> doctorIds;
  final bool isLoading;
  final String? searchError;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is _DoctorListSnapshot &&
        other.isLoading == isLoading &&
        other.searchError == searchError &&
        listEquals(other.doctorIds, doctorIds);
  }

  @override
  int get hashCode => Object.hash(
        Object.hashAll(doctorIds),
        isLoading,
        searchError,
      );
}
