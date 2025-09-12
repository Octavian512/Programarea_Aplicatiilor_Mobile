import 'package:flutter/material.dart';

class RatingStars extends StatelessWidget {
  final double rating;
  final int reviews;

  const RatingStars({
    super.key,
    required this.rating,
    required this.reviews,
  });

  @override
  Widget build(BuildContext context) {
    int fullStars = rating.floor();
    bool hasHalfStar = (rating - fullStars) >= 0.5;

    return Row(
      children: [
        for (int i = 0; i < fullStars; i++)
          const Icon(Icons.star, size: 16, color: Colors.amber),
        if (hasHalfStar)
          const Icon(Icons.star_half, size: 16, color: Colors.amber),
        for (int i = 0; i < (5 - fullStars - (hasHalfStar ? 1 : 0)); i++)
          const Icon(Icons.star_border, size: 16, color: Colors.amber),
        const SizedBox(width: 4),
        Text("($reviews)", style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
