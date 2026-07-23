import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import '../../../../core/network/api_client.dart';

class WebLoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final isLoading = false.obs;

  Future<void> login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar('Error', 'Email dan password tidak boleh kosong');
      return;
    }

    isLoading.value = true;
    try {
      final response = await ApiClient().dio.post('/auth/login', data: {
        'email': emailController.text,
        'password': passwordController.text,
      });

      if (response.data['success'] == true) {
        final token = response.data['data']['token'];
        
        // Simpan token ke lokal
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', token);
        
        Get.offAllNamed('/dashboard');
      }
    } on DioException catch (e) {
      String message = 'Terjadi kesalahan jaringan';
      if (e.response != null && e.response?.data != null) {
        message = e.response?.data['message'] ?? message;
      }
      Get.snackbar('Gagal Login', message, backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}
