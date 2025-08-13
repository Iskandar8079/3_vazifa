
import 'package:get/get.dart';
import 'package:shopping_cart_getx/models/product_model.dart';
import 'package:shopping_cart_getx/services/api_service.dart';

class ProductController extends GetxController {
  var products = <Product>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    fetchProducts();
    super.onInit();
  }

  void fetchProducts() async {
    try {
      isLoading(true);
      products.value = await ApiService.fetchProducts();
    } finally {
      isLoading(false);
    }
  }
}
