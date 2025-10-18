import 'package:flutter/material.dart';
import '../models/facility.dart';

class HomeTabProvider extends ChangeNotifier {
  String _selectedCategory = 'All';
  final TextEditingController _searchController = TextEditingController();

  String get selectedCategory => _selectedCategory;
  TextEditingController get searchController => _searchController;

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  // 🐾 Dummy facilities data mapped by location
  final Map<String, List<Facility>> _facilitiesByLocation = {
    'Hyderabad': [
      Facility(
        id: '1',
        name: 'Happy Paws Clinic',
        category: 'Vet',
        rating: 4,
        price: 500,
        distance: 2.5,
        isOpen: true,
        description: 'Expert pet care and vaccinations for your pets.',
        imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQCU8KSB_tAzIYc91bYzjovUxvku5ItCNtOew&s',
        availableSlots: ['09:00 AM', '11:00 AM', '01:00 PM', '03:00 PM'],
      ),
      Facility(
        id: '2',
        name: 'Fur & Shine Groomers',
        category: 'Grooming',
        rating: 5,
        price: 700,
        distance: 1.8,
        isOpen: true,
        description: 'Luxury grooming and spa experience for dogs and cats.',
        imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-pdfYCXSKvmS52NIWMpiP_qt92x4tAuf97g&s',
        availableSlots: ['10:00 AM', '12:00 PM', '04:00 PM'],
      ),
    ],
    'Bengaluru': [
      Facility(
        id: '3',
        name: 'Pet Palace',
        category: 'Boarding',
        rating: 4,
        price: 800,
        distance: 3.0,
        isOpen: true,
        description: 'Comfortable and hygienic boarding for your furry friends.',
        imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQFGw7rcjo20NswOhk0_Owwl_lG70kxzwDUFQ&s',
        availableSlots: ['09:00 AM', '01:00 PM', '05:00 PM'],
      ),
    ],
    'Pune': [
      Facility(
        id: '4',
        name: 'Pawsitive Care',
        category: 'Vet',
        rating: 5,
        price: 600,
        distance: 2.0,
        isOpen: false,
        description: 'Trusted clinic for dogs and cats with emergency services.',
        imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRKNzCj99BJN_25QjgeESKswj5j-J6vuspdkg&s',
        availableSlots: ['10:00 AM', '02:00 PM', '04:00 PM'],
      ),
    ],
  };

  /// Get facilities based on selected location
  List<Facility> getFacilitiesForLocation(String location) {
    return _facilitiesByLocation[location] ?? [];
  }

  /// Filter facilities by category and search query
  List<Facility> getFilteredFacilities({
    required String location,
  }) {
    final allFacilities = getFacilitiesForLocation(location);
    final query = _searchController.text.toLowerCase();

    return allFacilities.where((f) {
      final matchesSearch = query.isEmpty || f.name.toLowerCase().contains(query);
      final matchesCategory = _selectedCategory == 'All' || f.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
