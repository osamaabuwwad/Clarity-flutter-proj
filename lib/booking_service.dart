import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class BookingService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Add a new booking for the current user
  Future<void> saveBooking(String doctorName, String title, String notes) async {
    try {
      final userId = _auth.currentUser?.uid;
      if (userId == null) throw Exception("User not logged in");

      await _firestore.collection('bookings').add({
        'userId': userId,
        'doctorName': doctorName,
        'title': title,
        'notes': notes,
        'createdAt': Timestamp.now(),
      });
    } catch (e) {
      print("Error saving booking: $e");
      throw e; // Re-throw to handle in the UI
    }
  }

  // Get all bookings for the current user (read only)
  Stream<QuerySnapshot> getBookings() {
    try {
      final userId = _auth.currentUser?.uid;
      if (userId == null) return const Stream.empty();

      return _firestore
          .collection('bookings')
          .where('userId', isEqualTo: userId)
          .snapshots();
    } catch (e) {
      print("Error getting bookings: $e");
      return const Stream.empty();
    }
  }
}