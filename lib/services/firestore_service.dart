import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final _bookings = FirebaseFirestore.instance.collection('bookings');

  Future<void> addBooking({
    required String route,
    required String date,
    required int passengers,
  }) async {
    await _bookings.add({
      'route': route,
      'date': date,
      'passengers': passengers,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot> streamBookings() {
    return _bookings.orderBy('createdAt', descending: true).snapshots();
  }
}
