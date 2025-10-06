import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../models/store_model.dart';
// import '../widgets/section_header.dart';
import '../widgets/store_card.dart';

class StoreListingScreen extends StatelessWidget {
  const StoreListingScreen({Key? key}) : super(key: key);

  // --- Sample Product Data ---
  final List<Product> sampleProducts = const [
    Product(
      imageUrl:
          'https://images.pexels.com/photos/19090/pexels-photo.jpg?auto=compress&cs=tinysrgb&w=600',
      title: 'Classic Canvas Sneakers',
      price: '₹1899',
    ),
    Product(
      imageUrl:
          'https://images.pexels.com/photos/1124465/pexels-photo-1124465.jpeg?auto=compress&cs=tinysrgb&w=600',
      title: 'Stylish Aviator Sunglasses',
      price: '₹850',
    ),
    Product(
      imageUrl:
          'https://images.pexels.com/photos/2048548/pexels-photo-2048548.jpeg?auto=compress&cs=tinysrgb&w=600',
      title: 'Leather Strap Chronograph Watch',
      price: '₹4500',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // --- Sample Store Data ---
    final List<Store> stores = [
      Store(
        bannerUrl:
            'https://images.pexels.com/photos/1036623/pexels-photo-1036623.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
        offer: 'Flat 20% OFF',
        name: 'Getto Flash Store',
        distance: '27 mins',
        rating: 3.7,
        products: sampleProducts, // This card has products
      ),
      Store(
        bannerUrl:
            'https://images.pexels.com/photos/325876/pexels-photo-325876.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
        name: 'Urban Threads Fashion House',
        distance: '15 mins',
        rating: 4.8,
        products: const [], // This card has no products
      ),
      Store(
        bannerUrl:
            'https://images.pexels.com/photos/298863/pexels-photo-298863.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
        name: 'Elegance Boutique',
        distance: '22 mins',
        rating: 4.5,
        products: const [], // This card has no products
      ),
      Store(
        bannerUrl:
            'https://images.pexels.com/photos/934070/pexels-photo-934070.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
        offer: 'SALE 50% OFF',
        name: 'Classic Denim',
        distance: '32 mins',
        rating: 4.1,
        products: sampleProducts, // This card also has products
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: ListView(
          children: [
            //const SectionHeader(title: 'Top Stores Near You'),
            ...stores.map((store) => StoreCard(store: store)).toList(),
          ],
        ),
      ),
    );
  }
}
