import 'package:flutter/material.dart';
import '../models/facility.dart';
import '../models/booking.dart';
import 'booking_tab_provider.dart';
import 'package:provider/provider.dart';

class FacilityDetailsProvider extends ChangeNotifier {
  String petType = 'Dog';
  DateTime selectedDate = DateTime.now();
  String selectedSlot = '';

  void setPetType(String value) {
    petType = value;
    notifyListeners();
  }

  void setDate(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }

  void setSlot(String slot) {
    selectedSlot = slot;
    notifyListeners();
  }

  /// Confirm booking
  void confirmBooking(BuildContext context, Facility facility) {
    if (selectedSlot.isEmpty) return;

    final booking = Booking(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      facilityName: facility.name,
      petType: petType,
      dateTime: DateTime(
        selectedDate.year,
        selectedDate.month,
        selectedDate.day,
        int.parse(selectedSlot.split(':')[0]),
        int.parse(selectedSlot.split(':')[1].split(' ')[0]),
      ),
      facilityId: facility.id,
    );

    Provider.of<BookingProvider>(context, listen: false).addBooking(booking);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Appointment booked successfully for ${facility.name} on ${selectedDate.toString().split(' ')[0]} at $selectedSlot.',
        ),
      ),
    );
  }
}
