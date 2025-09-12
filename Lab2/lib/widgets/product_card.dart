import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/product.dart';
import '../pages/product_detail_page.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback? onFavoritePressed;

  const ProductCard({
    Key? key,
    required this.product,
    this.onFavoritePressed,
  }) : super(key: key);

  static const double cardWidth = 150.0;
  static const double imageWidth = 148.0;
  static const double imageHeight = 184.0;
  static const double infoSectionHeight = 110.0;
  static const double totalCardHeight = 299.0;

  Widget _buildProductImage() {
    final String imageUrl = product.imageUrls.isNotEmpty
        ? product.imageUrls[0]
        : 'assets/images/placeholder.png';

    return Container(
      height: imageHeight,
      width: cardWidth,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Imaginea Produsului
          Container(
            width: imageWidth,
            height: imageHeight,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                imageUrl,
                height: imageHeight,
                width: imageWidth,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
                errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.image_not_supported, size: 40, color: Colors.grey),
              ),
            ),
          ),

          // Eticheta: NEW sau Discount (cu prioritate la NEW)
          if (product.isNew || (product.discount != null && product.discount! > 0))
            Align(
              alignment: Alignment.topLeft,
              child: Container(
                margin: const EdgeInsets.only(top: 8.0, left: 9.0),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
                  decoration: BoxDecoration(
                    color: product.isNew ? const Color(0xFF222222) : Colors.red[700],
                    borderRadius: BorderRadius.circular(22.0),
                  ),
                  child: Text(
                    product.isNew ? 'NEW' : '-${product.discount}%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12.0,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Metropolis',
                    ),
                  ),
                ),
              ),
            ),

          // Iconița de Favorite
          Align(
            alignment: Alignment.bottomRight,
            child: Container(
              margin: const EdgeInsets.only(bottom: 8.0, right: 9.0),
              child: Container(
                height: 36.0,
                width: 36.0,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      offset: const Offset(0, 4),
                      blurRadius: 4.0,
                    ),
                  ],
                ),
                child: IconButton(
                  icon: const Icon(Icons.favorite_border, size: 20.0, color: Colors.grey),
                  padding: EdgeInsets.zero,
                  onPressed: onFavoritePressed,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingSection() {
    return SizedBox(
      width: 95.0,
      height: 14.0,
      child: Row(
        children: [
          Row(
            children: List.generate(
              5,
                  (index) => Icon(
                index < product.rating.round() ? Icons.star : Icons.star_border,
                size: 14.0,
                color: Colors.amber,
              ),
            ),
          ),
          const SizedBox(width: 4.0),
          Expanded(
            child: Text(
              '(${product.reviews})',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
                fontFamily: 'Metropolis',
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductInfo() {
    return SizedBox(
      height: infoSectionHeight,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildRatingSection(),
            Text(
              product.brand,
              style: const TextStyle(
                fontSize: 11.0,
                fontWeight: FontWeight.w400,
                color: Colors.grey,
                fontFamily: 'Metropolis',
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              product.title,
              style: const TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.w600,
                fontFamily: 'Metropolis',
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            _buildPriceSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceSection() {
    return Row(
      children: [
        if (product.oldPrice != null && product.discount != null && product.discount! > 0)
          Text(
            '${product.oldPrice!.toStringAsFixed(0)}\$',
            style: const TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.w400,
              color: Colors.grey,
              decoration: TextDecoration.lineThrough,
              fontFamily: 'Metropolis',
            ),
          ),
        if (product.oldPrice != null && product.discount != null && product.discount! > 0)
          const SizedBox(width: 4.0),
        Text(
          '${product.price.toStringAsFixed(0)}\$',
          style: TextStyle(
            fontSize: 14.0,
            fontWeight: FontWeight.w600,
            color: (product.discount != null && product.discount! > 0)
                ? Colors.red[700]
                : Colors.black,
            fontFamily: 'Metropolis',
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(() => ProductDetailPage(product: product));
      },
      child: SizedBox(
        height: totalCardHeight,
        child: Container(
          width: cardWidth,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProductImage(),
              const SizedBox(height: 5.0),
              _buildProductInfo(),
            ],
          ),
        ),
      ),
    );
  }
}