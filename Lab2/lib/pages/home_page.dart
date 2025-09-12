import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';
import '../models/product.dart';
import '../widgets/banner_widget.dart';
import '../widgets/product_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key}); // ← IMPORTANT: Adăugat const

  // Constante
  final double cardRowHeight = 305.0;

  @override
  Widget build(BuildContext context) {
    // ← MUTAT AICI: Accesăm controller-ul în build(), nu în constructor
    final ProductController controller = Get.find<ProductController>();

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner-ul rămâne static
            BannerWidget(
              Image.asset("assets/images/banner.jpg", fit: BoxFit.cover),
              title: 'Street clothes',
            ),
            const SizedBox(height: 34.0),

            // Obx ascultă variabilele reactive
            Obx(() {
              // 1. DACĂ SE ÎNCARCĂ: Afișăm un indicator
              if (controller.isLoading.value) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: 32.0),
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              // 2. DACĂ SUNT GATA: Afișăm listele filtrate
              if (controller.allProducts.isNotEmpty) {
                final List<Product> saleProducts = controller.saleProducts;
                final List<Product> newProducts = controller.newProducts;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // SECȚIUNEA 1: SALE
                    if (saleProducts.isNotEmpty) ...[
                      _sectionTitle('Sale', 'Super summer sale', () {}),
                      _buildProductRow(saleProducts),
                      const SizedBox(height: 28.0),
                    ],

                    // SECȚIUNEA 2: NEW
                    if (newProducts.isNotEmpty) ...[
                      _sectionTitle('New', 'You\'ve never seen it before!', () {}),
                      _buildProductRow(newProducts),
                    ],
                  ],
                );
              }

              // 3. DACĂ LISTA E GOALĂ:
              return const Center(
                child: Padding(
                  padding: EdgeInsets.only(top: 32.0),
                  child: Text("Nu s-au găsit produse."),
                ),
              );
            }),
            const SizedBox(height: 24.0),
          ],
        ),
      ),
    );
  }

  // Widget auxiliar pentru a construi rândul de carduri
  Widget _buildProductRow(List<Product> products) {
    return SizedBox(
      height: cardRowHeight,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        scrollDirection: Axis.horizontal,
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(right: index < products.length - 1 ? 16.0 : 0.0),
            child: ProductCard(product: products[index]),
          );
        },
      ),
    );
  }

  // Funcția sectionTitle ca metodă privată
  Widget _sectionTitle(String title, String subtitle, VoidCallback onViewAll) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 75.0,
                height: 34.0,
                child: Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'Metropolis',
                      fontWeight: FontWeight.w700,
                      fontSize: 34.0,
                      height: 1.0,
                    )
                ),
              ),
              const SizedBox(height: 4.0),
              SizedBox(
                width: 170.0,
                height: 11.0,
                child: Text(
                  subtitle,
                  style: const TextStyle(
                    fontFamily: 'Metropolis',
                    fontWeight: FontWeight.w400,
                    fontSize: 11.0,
                    color: Colors.grey,
                    height: 1.0,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 10.0),
            ],
          ),

          SizedBox(
            width: 41.0,
            height: 11.0,
            child: TextButton(
              onPressed: onViewAll,
              style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap
              ),
              child: const Text(
                  "View all",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 10,
                    fontFamily: 'Metropolis',
                  )
              ),
            ),
          ),
        ],
      ),
    );
  }
}