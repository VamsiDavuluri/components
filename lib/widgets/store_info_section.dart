import 'package:flutter/material.dart';
import '../models/store_model.dart';
import 'gradient_icon.dart';
import 'rating_stars.dart';

class StoreInfoSection extends StatelessWidget {
  final Store store;
  final bool isExpanded;
  final VoidCallback onExpandPressed;

  const StoreInfoSection({
    Key? key,
    required this.store,
    required this.isExpanded,
    required this.onExpandPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final String displayName = store.name.length > 15
        ? '${store.name.substring(0, 15)}...'
        : store.name;

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 38.5,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  displayName,
                  style: const TextStyle(
                    fontFamily: 'Sora',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(width: 12),
                Container(width: 1, height: 18, color: Colors.grey.shade300),
                const SizedBox(width: 10),
                GradientIcon(
                  icon: Icons.bolt,
                  size: 18,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00A8A8), Color(0xFF26D0CE)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  store.distance,
                  style: const TextStyle(
                    fontFamily: 'Sora',
                    fontSize: 12,
                    fontWeight: FontWeight.w300,
                    color: Color(0xFF616161),
                  ),
                ),
                const Spacer(),
                if (store.products.isNotEmpty)
                  IconButton(
                    icon: Icon(
                      isExpanded ? Icons.expand_less : Icons.expand_more,
                    ),
                    color: const Color(0xFF616161),
                    onPressed: onExpandPressed,
                  ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              RatingStars(rating: store.rating),
              const SizedBox(width: 8),
              Text(
                store.rating.toString(),
                style: const TextStyle(
                  fontFamily: 'Sora',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF424242),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
