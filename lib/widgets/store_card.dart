import 'package:flutter/material.dart';
import '../models/store_model.dart';
import 'banner_section.dart'; // Import new widget
import 'product_card.dart';
import 'store_info_section.dart'; // Import new widget

class StoreCard extends StatefulWidget {
  final Store store;
  const StoreCard({Key? key, required this.store}) : super(key: key);

  @override
  State<StoreCard> createState() => _StoreCardState();
}

class _StoreCardState extends State<StoreCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            spreadRadius: 0,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Use the new reusable widgets
            BannerSection(
              bannerUrl: widget.store.bannerUrl,
              offer: widget.store.offer,
            ),
            StoreInfoSection(
              store: widget.store,
              isExpanded: _isExpanded,
              onExpandPressed: () {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
              },
            ),
            _buildExpandableProductSection(), // This one remains a helper for now
          ],
        ),
      ),
    );
  }

  // This method remains here as it's tightly coupled with the state of this specific card.
  Widget _buildExpandableProductSection() {
    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      child: _isExpanded && widget.store.products.isNotEmpty
          ? Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: widget.store.products.length,
                itemBuilder: (context, index) {
                  return ProductCard(product: widget.store.products[index]);
                },
              ),
            )
          : const SizedBox.shrink(),
    );
  }
}
