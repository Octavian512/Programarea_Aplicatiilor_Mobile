import 'package:get/get.dart';
import '../models/product.dart';

// Controller specific pentru gestionarea stării de pe ProductDetailPage
class ProductDetailController extends GetxController {
  final Product product;

  // Stările reactive pentru mărimea și culoarea selectate.
  // Folosim .obs pentru ca UI-ul (Obx) să reacționeze la schimbări.
  late RxString selectedSize;
  late RxString selectedColor;

  ProductDetailController({required this.product});

  @override
  void onInit() {
    super.onInit();
    String initialSize = product.availableSizes.isNotEmpty ? product.availableSizes.first : 'S';
    String initialColor = product.availableColors.isNotEmpty ? product.availableColors.first : 'Black';

    selectedSize = initialSize.obs;
    selectedColor = initialColor.obs;
  }

  void setSelectedSize(String? size) {
    if (size != null) {
      selectedSize.value = size;
      Get.log("Mărime selectată: $size");
    }
  }

  void setSelectedColor(String? color) {
    if (color != null) {
      selectedColor.value = color;
      Get.log("Culoare selectată: $color");
    }
  }
}
