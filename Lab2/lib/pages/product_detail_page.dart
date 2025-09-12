import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../controllers/product_detail_controller.dart';
import '../widgets/custom_star_rating.dart';
import '../controllers/product_controller.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;

  ProductDetailPage({super.key, required this.product});

  ProductDetailController get controller => Get.put(
    ProductDetailController(product: product),
    tag: product.id,
  );

  @override
  Widget build(BuildContext context) {
    // Accesează controllerul global
    final productController = Get.find<ProductController>();

    // Elimină produsul curent din listele filtrate
    final saleProducts = productController.saleProducts
        .where((p) => p.id != product.id)
        .toList();

    final newProducts = productController.newProducts
        .where((p) => p.id != product.id)
        .toList();

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(product.title),
        backgroundColor: Colors.white,
        elevation: 0.5,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.grey),
            onPressed: () {
              Get.snackbar(
                'Favorite',
                'Adăugat la favorite.',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.black87,
                colorText: Colors.white,
                duration: const Duration(seconds: 2),
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SizedBox(
          height: 50.0,
          child: GestureDetector(
            onTap: () {
              Get.snackbar(
                'Adăugat în Coș',
                '${product.title} (Mărime: ${controller.selectedSize.value}, Culoare: ${controller.selectedColor.value})',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.black,
                colorText: Colors.white,
                duration: const Duration(seconds: 3),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(25.0),
              ),
              alignment: Alignment.center,
              child: const Text(
                'ADAUGĂ ÎN COȘ',
                style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Galerie de imagini
            SizedBox(
              height: 450,
              child: PageView.builder(
                itemCount: product.imageUrls.length,
                itemBuilder: (context, index) {
                  return Center(
                    child: Image.asset(
                      product.imageUrls[index],
                      fit: BoxFit.contain,
                      width: double.infinity,
                      errorBuilder: (context, error, stackTrace) =>
                      const Center(child: Icon(Icons.broken_image, size: 80, color: Colors.grey)),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Selectoare Mărime & Culoare
                  Row(
                    children: [
                      _buildDropdownSelector(
                        title: 'Size',
                        currentValueRx: controller.selectedSize,
                        items: product.availableSizes,
                        onChanged: controller.setSelectedSize,
                      ),
                      const SizedBox(width: 16),
                      _buildDropdownSelector(
                        title: 'Color',
                        currentValueRx: controller.selectedColor,
                        items: product.availableColors,
                        onChanged: controller.setSelectedColor,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Detalii produs
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.brand,
                              style: const TextStyle(color: Colors.grey, fontSize: 14),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              product.title,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (product.discount != null && product.discount! > 0)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '${product.oldPrice!.toStringAsFixed(0)}\$',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                            Text(
                              '${product.price.toStringAsFixed(0)}\$',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        )
                      else
                        Text(
                          '${product.price.toStringAsFixed(0)}\$',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  RatingStars(rating: product.rating, reviews: product.reviews),
                  const SizedBox(height: 24),

                  // Descriere
                  const Text(
                    "Descriere",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.description,
                    style: const TextStyle(fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 30),

                  // Secțiuni Shipping & Support
                  ListTile(
                    title: const Text('Shipping info'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Get.snackbar(
                        'Shipping Info',
                        'Livram în 2-5 zile lucrătoare. Returnează gratuit în 30 de zile.',
                        snackPosition: SnackPosition.BOTTOM,
                      );
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    title: const Text('Support'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Get.snackbar(
                        'Support',
                        'Ai întrebări? Scrie-ne la support@magazin.ro sau sună la 07xx xxx xxx.',
                        snackPosition: SnackPosition.BOTTOM,
                      );
                    },
                  ),
                  const SizedBox(height: 20),

                  // Secțiunea "Sale"
                  if (saleProducts.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Sale",
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const Text(
                          "Super summer sale",
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 300,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: saleProducts.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 16.0),
                                child: ProductCard(product: saleProducts[index]),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),

                  // Secțiunea "New"
                  if (newProducts.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "New",
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const Text(
                          "You've never seen it...",
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 300,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: newProducts.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 16.0),
                                child: ProductCard(product: newProducts[index]),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownSelector({
    required String title,
    required RxString currentValueRx,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Obx(() => Expanded(
      child: Container(
        height: 40.0,
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: currentValueRx.value.isNotEmpty && items.contains(currentValueRx.value)
                ? currentValueRx.value
                : items.isNotEmpty ? items.first : null,
            hint: Text(title),
            isExpanded: true,
            style: const TextStyle(color: Colors.black, fontSize: 16),
            icon: const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
            items: items.map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ),
    ));
  }
}