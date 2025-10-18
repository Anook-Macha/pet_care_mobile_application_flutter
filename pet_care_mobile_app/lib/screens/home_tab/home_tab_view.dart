import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_constants.dart';
import '../../providers/home_screen_provider.dart';
import '../../providers/home_tab_provider.dart';
import '../../providers/location_provider.dart';
import '../location_picker.dart';
import 'facility_card.dart';

class HomeTabView extends StatelessWidget {
  const HomeTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Consumer2<HomeTabProvider, LocationProvider>(
        builder: (context, homeProvider, locationProvider, _) {
          final filteredFacilities = homeProvider.getFilteredFacilities(
            location: locationProvider.selectedLocation,
          );

          return Scaffold(
            backgroundColor: Colors.grey.shade100,
          appBar: AppBar(
            title: const Text(AppConstants.appName),
            actions: [
              IconButton(
                icon: const Icon(Icons.person),
                onPressed: () {
                  context.read<HomeScreenProvider>().changeTab(2);
                },
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Location Picker
                 Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (_) => const LocationPicker(),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.location_on),
                          const SizedBox(width: 8),
                          Text(locationProvider.selectedLocation),
                          const Icon(Icons.arrow_drop_down),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Search Bar
                TextField(
                  controller: homeProvider.searchController,
                  decoration: InputDecoration(
                      hintText: 'Search for facilities...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onChanged: (_) => homeProvider.notifyListeners(),
                  ),
                  const SizedBox(height: 16),

                  // Category Filter
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: ['All', 'Vet', 'Grooming', 'Boarding','Training','Pet Store']
                          .map(
                            (category) => Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: ChoiceChip(
                                label: Text(category),
                                selected:
                                    homeProvider.selectedCategory == category,
                                onSelected: (_) =>
                                    homeProvider.setCategory(category),
                                selectedColor: Colors.blue.shade100,
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Facilities List
                  Expanded(
                    child: filteredFacilities.isEmpty
                        ? const Center(
                            child: Text(
                              'No facilities found for this location',
                            ),
                          )
                        : ListView.builder(
                            itemCount: filteredFacilities.length,
                            itemBuilder: (context, index) {
                              final facility = filteredFacilities[index];
                              return FacilityCard(facility: facility);
                            },
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      
    );
  }
}
