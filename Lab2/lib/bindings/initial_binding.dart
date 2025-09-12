import 'package:get/get.dart';
import '../controllers/product_controller.dart';

/// Binding pentru inițializarea dependențelor globale
/// Acest binding se execută automat când aplicația pornește
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Inițializăm ProductController ca dependență globală
    // permanent: true = controller-ul rămâne în memorie pe toată durata aplicației
    Get.put(ProductController(), permanent: true);

    // Aici poți adăuga și alte controller-e globale în viitor:
    // Get.put(AuthController(), permanent: true);
    // Get.put(CartController(), permanent: true);
    // Get.lazyPut(() => SettingsController()); // se creează doar când e apelat
  }
}