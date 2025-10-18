class Facility {
  final String id;
  final String name;
  final String category;
  final double rating;
  final double price;
  final double distance;
  final bool isOpen;
  final String imageUrl;
  final String description;
  final List<String> availableSlots;
 
  Facility({
    required this.id,
    required this.name,
    required this.category,
    required this.rating,
    required this.price,
    required this.distance,
    required this.isOpen,
    required this.imageUrl,
    required this.description,
    required this.availableSlots,
  });
}