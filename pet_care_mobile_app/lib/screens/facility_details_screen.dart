import 'package:flutter/material.dart';
import 'package:pet_care_mobile_app/providers/home_screen_provider.dart';
import 'package:provider/provider.dart';
import '../../core/app_routes.dart';
import '../../models/facility.dart';
import '../providers/facility_deatils_provider.dart';

class FacilityDetailsScreen extends StatelessWidget {
  const FacilityDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Facility facility = ModalRoute.of(context)?.settings.arguments as Facility;

    return ChangeNotifierProvider(
      create: (_) => FacilityDetailsProvider(),
      child: Consumer<FacilityDetailsProvider>(
        builder: (context, provider, _) {
          return Scaffold(
            appBar: AppBar(title: Text(facility.name)),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image
                  Container(
                    height: 200,
                    width: double.infinity,
                    color: Colors.grey,
                    child: Image.network(
                      facility.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(Icons.pets, size: 100),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(facility.name,
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                        Text(facility.category),
                        Row(
                          children: [
                            ...List.generate(
                              5,
                              (i) => Icon(
                                i < facility.rating ? Icons.star : Icons.star_border,
                                color: Colors.amber,
                              ),
                            ),
                            Text(' ${facility.rating}'),
                          ],
                        ),
                        Text('From ₹${facility.price}'),
                        Text('${facility.distance} km'),
                        if (facility.isOpen)
                          const Text('Open Now', style: TextStyle(color: Colors.green)),
                        const SizedBox(height: 10),
                        Text(facility.description),

                        const SizedBox(height: 20),
                        const Text('Select Pet Type',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

                        DropdownButton<String>(
                          value: provider.petType,
                          isExpanded: true,
                          items: ['Dog', 'Cat', 'Other'].map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                          onChanged: (String? newValue) =>
                              provider.setPetType(newValue ?? 'Dog'),
                        ),

                        const SizedBox(height: 20),
                        const Text('Select Date & Time',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

                        ListTile(
                          title: Text(provider.selectedDate.toString().split(' ')[0]),
                          trailing: const Icon(Icons.calendar_today),
                          onTap: () async {
                            final date = await showDatePicker(
                              context: context,
                              initialDate: provider.selectedDate,
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now().add(const Duration(days: 30)),
                            );
                            if (date != null) provider.setDate(date);
                          },
                        ),

                        const SizedBox(height: 10),

                        DropdownButton<String>(
                          value:
                              provider.selectedSlot.isEmpty ? null : provider.selectedSlot,
                          hint: const Text('Select Time Slot'),
                          isExpanded: true,
                          items: facility.availableSlots.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                          onChanged: (String? newValue) =>
                              provider.setSlot(newValue ?? ''),
                        ),

                        const SizedBox(height: 20),

                        ElevatedButton(
                          onPressed: provider.selectedSlot.isEmpty
                              ? null
                              : () {
                                  provider.confirmBooking(context, facility);
                                  // Switch tab to My Bookings
                                  Provider.of<HomeScreenProvider>(
                                    context,
                                    listen: false,
                                  ).changeTab(1);

                                  // Navigate back to home
                                  Navigator.pushNamedAndRemoveUntil(
                                    context,
                                    AppRoutes.home,
                                    (route) => false,
                                  );
                                },
                          child: const Text('Confirm Booking'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
