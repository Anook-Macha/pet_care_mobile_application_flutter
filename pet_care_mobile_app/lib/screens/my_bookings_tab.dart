import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/booking_tab_provider.dart';
 
class MyBookingsTab extends StatelessWidget {
  const MyBookingsTab({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Bookings')),
      body: Consumer<BookingProvider>(
        builder: (context, bookingProvider, child) {
          final bookings = bookingProvider.bookings;
          if (bookings.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.event_busy, size: 100, color: Colors.grey),
                  SizedBox(height: 20),
                  Text('No bookings yet', style: TextStyle(fontSize: 18)),
                ],
              ),
            );
          }
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal:  8.0, vertical: 8.0),
            child: ListView.separated(
              itemCount: bookings.length,
              itemBuilder: (context, index) {
                final booking = bookings[index];
                return Card(
                  color: Colors.blue.shade100,
                  child: ListTile(
                    title: Text(booking.facilityName),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Pet: ${booking.petType}'),
                        Text('Date: ${booking.dateTime.toString().split(' ')[0]}'),
                        Text('Time: ${booking.dateTime.hour}:${booking.dateTime.minute.toString().padLeft(2, '0')}'),
                        Text('ID: ${booking.id}'),
                      ],
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => SizedBox(height: 10,),
            ),
          );
        },
      ),
    );
  }
}