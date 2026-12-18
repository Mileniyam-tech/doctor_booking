import 'dart:async';
import 'dart:math';

import '../models/doctor.dart';

export '../models/doctor.dart';

class BookingException implements Exception {
  final String message;
  BookingException([this.message = 'Booking failed. Please try again.']);

  @override
  String toString() => 'BookingException: $message';
}

class SlotUpdate {
  final String doctorId;
  final int newSlotCount;
  const SlotUpdate(this.doctorId, this.newSlotCount);
}

abstract class BookingRepository {
  Future<List<Doctor>> search(String query, {required bool availableOnly});
  Future<void> bookSlot(String doctorId);
  Stream<SlotUpdate> watchSlotUpdates();
}

class MockBookingRepository implements BookingRepository {
  final _random = Random();

  final List<Doctor> _db = [
    const Doctor(
      id: '1',
      name: 'Dr. Aarav Sharma',
      specialty: 'Cardiology',
      availableSlots: 4,
    ),
    const Doctor(
      id: '2',
      name: 'Dr. Priya Nair',
      specialty: 'Dermatology',
      availableSlots: 2,
    ),
    const Doctor(
      id: '3',
      name: 'Dr. Rohan Kulkarni',
      specialty: 'Orthopedics',
      availableSlots: 0,
    ),
    const Doctor(
      id: '4',
      name: 'Dr. Sneha Deshmukh',
      specialty: 'Cardiology',
      availableSlots: 5,
    ),
    const Doctor(
      id: '5',
      name: 'Dr. Vikram Mehta',
      specialty: 'Pediatrics',
      availableSlots: 1,
    ),
    const Doctor(
      id: '6',
      name: 'Dr. Ananya Iyer',
      specialty: 'Dermatology',
      availableSlots: 3,
    ),
    const Doctor(
      id: '7',
      name: 'Dr. Kabir Joshi',
      specialty: 'Neurology',
      availableSlots: 0,
    ),
    const Doctor(
      id: '8',
      name: 'Dr. Meera Patil',
      specialty: 'Pediatrics',
      availableSlots: 6,
    ),
    const Doctor(
      id: '9',
      name: 'Dr. Siddharth Rao',
      specialty: 'Orthopedics',
      availableSlots: 2,
    ),
    const Doctor(
      id: '10',
      name: 'Dr. Neha Verma',
      specialty: 'Neurology',
      availableSlots: 4,
    ),
  ];

  @override
  Future<List<Doctor>> search(String query, {required bool availableOnly}) async {
    // Simulate variable network latency (300ms to 1400ms)
    final delayMs = 300 + _random.nextInt(1101);
    await Future<void>.delayed(Duration(milliseconds: delayMs));

    final normalizedQuery = query.trim().toLowerCase();
    return _db.where((doctor) {
      if (availableOnly && doctor.availableSlots <= 0) {
        return false;
      }
      if (normalizedQuery.isEmpty) {
        return true;
      }
      return doctor.name.toLowerCase().contains(normalizedQuery) ||
          doctor.specialty.toLowerCase().contains(normalizedQuery);
    }).toList(growable: false);
  }

  @override
  Future<void> bookSlot(String doctorId) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (_random.nextInt(4) == 0) throw BookingException();

    final index = _db.indexWhere((d) => d.id == doctorId);
    if (index != -1 && _db[index].availableSlots > 0) {
      _db[index] = _db[index].copyWith(
        availableSlots: _db[index].availableSlots - 1,
      );
    }
  }

  @override
  Stream<SlotUpdate> watchSlotUpdates() {
    return Stream.periodic(const Duration(seconds: 3), (_) {
      final index = _random.nextInt(_db.length);
      final newSlotCount = _random.nextInt(6); // 0 to 5
      final updated = _db[index].copyWith(availableSlots: newSlotCount);
      _db[index] = updated;
      return SlotUpdate(updated.id, newSlotCount);
    });
  }
}
