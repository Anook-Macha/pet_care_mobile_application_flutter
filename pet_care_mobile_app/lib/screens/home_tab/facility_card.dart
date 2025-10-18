import 'package:flutter/material.dart';
import 'package:pet_care_mobile_app/core/app_colors.dart';
import 'package:pet_care_mobile_app/widgets/reusable_elevated_button.dart';

import '../../core/app_routes.dart';
import '../../models/facility.dart';

class FacilityCard extends StatelessWidget {
  final Facility facility;

  const FacilityCard({super.key, required this.facility});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.white,
      margin: const EdgeInsets.symmetric( vertical: 8),
      child: ListTile(
        leading: Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            border: Border.all(color: const Color.fromARGB(255, 211, 211, 211)),
          ),
          child: Image.network(
            facility.imageUrl,
            fit: BoxFit.fill,
            errorBuilder: (_, __, ___) => const Icon(Icons.pets),
          ),
        ),
        title: Text(facility.name, style: TextTheme.of(context).titleMedium),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(facility.category),
            Row(
              children: [
                ...List.generate(
                  5,
                  (i) => Icon(
                    i < facility.rating ? Icons.star : Icons.star_border,
                    size: 16,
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
            ReusableElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.facilityDetails,
                  arguments: facility,
                );
              },
              label: 'View Details',
            ),
          ],
        ),
      ),
    );
  }
}
