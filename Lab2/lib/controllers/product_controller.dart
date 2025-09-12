import 'package:get/get.dart';
import '../models/product.dart';
import '../data/product_service.dart';

class ProductController extends GetxController {

  var isLoading = true.obs;
  var allProducts = <Product>[].obs;
  var saleProducts = <Product>[].obs;
  var newProducts = <Product>[].obs;

  @override
  void onInit() {
    // onInit este apelat imediat după ce controllers-ul este alocat în memorie
    fetchProducts();
    super.onInit();
  }

  // Metoda principală pentru încărcarea datelor
  void fetchProducts() async {
    try {
      isLoading(true);

      // Apelăm serviciul asincron pentru a prelua datele JSON
      var products = await ProductService.loadProducts();

      if (products.isNotEmpty) {

        allProducts.value = products;

        _filterProducts();
      }
    } catch (e) {
      // Afișăm eroarea (poate fi logată și cu Get.log)
      Get.snackbar('Eroare la încărcare', 'Nu s-au putut prelua produsele: $e');
    } finally {
      isLoading(false);
    }
  }

  // Metodă pentru filtrarea produselor în cele două categorii afișate pe HomePage
  void _filterProducts() {
    // Filtrează produsele la reducere (discount > 0)
    var saleList = allProducts
        .where((p) => (p.discount ?? 0) > 0)
        .take(3)
        .toList();

    // Filtrează produsele noi (isNew == true)
    var newList = allProducts
        .where((p) => p.isNew)
        .take(3)
        .toList();

    // Actualizăm listele reactive. UI-ul va reacționa automat
    saleProducts.value = saleList;
    newProducts.value = newList;
  }
}