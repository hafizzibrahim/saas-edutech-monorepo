import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import '../../../../core/network/api_client.dart';

class DashboardController extends GetxController {
  final currentPin = ''.obs;
  final isLoading = false.obs;
  final selectedIndex = 0.obs;

  void changeTab(int index) {
    selectedIndex.value = index;
  }

  Future<void> generatePin() async {
    isLoading.value = true;
    try {
      final response = await ApiClient().dio.post('/auth/generate-pin');

      if (response.data['success'] == true) {
        currentPin.value = response.data['data']['pin'];
        Get.snackbar('Sukses', 'PIN berhasil digenerate dan berlaku 24 jam');
      }
    } on DioException catch (e) {
      String message = 'Terjadi kesalahan jaringan';
      if (e.response != null && e.response?.data != null) {
        message = e.response?.data['message'] ?? message;
      }
      Get.snackbar('Gagal Generate', message);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    Get.offAllNamed('/web-login');
  }
}
