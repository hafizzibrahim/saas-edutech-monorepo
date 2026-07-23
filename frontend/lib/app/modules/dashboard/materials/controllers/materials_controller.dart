import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'dart:async';
import '../../../../core/network/api_client.dart';

class MaterialsController extends GetxController {
  final materials = [].obs;
  final isLoading = false.obs;
  Timer? _debounce;

  @override
  void onInit() {
    super.onInit();
    fetchMaterials();
  }

  Future<void> fetchMaterials({String keyword = ''}) async {
    isLoading.value = true;
    try {
      final response = await ApiClient().dio.get('/materials', queryParameters: {
        'search': keyword,
        'limit': 50, // Get a lot for the MVP showcase
      });

      if (response.data['success'] == true) {
        materials.value = response.data['data'];
      }
    } on DioException catch (e) {
      Get.snackbar('Error', 'Gagal memuat katalog materi');
    } finally {
      isLoading.value = false;
    }
  }

  void search(String keyword) {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      fetchMaterials(keyword: keyword);
    });
  }
}
