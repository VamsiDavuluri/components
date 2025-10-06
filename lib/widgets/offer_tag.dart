import 'package:flutter/material.dart';

class OfferTag extends StatelessWidget {
  final String text;
  final IconData iconData;

  const OfferTag({
    Key? key,
    required this.text,
    this.iconData = Icons.local_offer_outlined, // A suitable default icon
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _OfferTagClipper(),
      child: Container(
        color: const Color(0xFF00A8A8),
        padding: const EdgeInsets.fromLTRB(
          16,
          4,
          8,
          4,
        ), // Adjust padding for shape
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(iconData, color: Colors.white, size: 14),
            const SizedBox(width: 6),
            Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// CustomClipper to create the tag shape
class _OfferTagClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final double notchWidth = 10.0; // The width of the "V" shape notch

    path.moveTo(size.width, 0); // Top-right corner
    path.lineTo(size.width, size.height); // Bottom-right corner
    path.lineTo(notchWidth, size.height); // Bottom-left corner
    path.lineTo(0, size.height / 2); // Mid-point of the V notch
    path.lineTo(notchWidth, 0); // Top-left corner
    path.close(); // Connect back to top-right

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
