import 'product_model.dart'; // Import the new product model

class Store {
  final String bannerUrl;
  final String? offer;
  final String name;
  final String distance;
  final double rating;
  final List<Product> products; // Add this line

  // The hasProducts field is no longer needed,
  // as we can check if the products list is empty.

  const Store({
    required this.bannerUrl,
    this.offer,
    required this.name,
    required this.distance,
    required this.rating,
    this.products = const [], // Default to an empty list
  });
}
