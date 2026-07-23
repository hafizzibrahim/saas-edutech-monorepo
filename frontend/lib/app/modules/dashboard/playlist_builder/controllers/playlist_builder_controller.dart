import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../../../../core/network/api_client.dart';

class PlaylistBuilderController extends GetxController {
  final titleController = TextEditingController();
  
  final materials = [].obs;
  final selectedMaterialIds = <String>[].obs;
  
  final isLoadingMaterials = false.obs;
  final isSaving = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchMaterials();
  }

  Future<void> fetchMaterials() async {
    isLoadingMaterials.value = true;
    try {
      final response = await ApiClient().dio.get('/materials', queryParameters: {'limit': 50});
      if (response.data['success'] == true) {
        materials.value = response.data['data'];
      }
    } catch (e) {
      Get.snackbar('Error', 'Gagal memuat daftar materi');
    } finally {
      isLoadingMaterials.value = false;
    }
  }

  void toggleSelection(String id) {
    if (selectedMaterialIds.contains(id)) {
      selectedMaterialIds.remove(id);
    } else {
      selectedMaterialIds.add(id);
    }
  }

  Future<void> savePlaylist() async {
    if (titleController.text.isEmpty) {
      Get.snackbar('Validasi', 'Nama playlist tidak boleh kosong');
      return;
    }

    isSaving.value = true;
    try {
      final today = DateTime.now().toIso8601String().split('T')[0];
      
      final response = await ApiClient().dio.post('/playlists', data: {
        'title': titleController.text,
        'date': today,
        'material_ids': selectedMaterialIds.toList(),
      });

      if (response.data['success'] == true) {
        Get.snackbar('Sukses', 'Playlist berhasil disimpan untuk hari ini', backgroundColor: Colors.green, colorText: Colors.white);
        titleController.clear();
        selectedMaterialIds.clear();
      }
    } on DioException catch (e) {
      String message = 'Gagal menyimpan playlist';
      if (e.response != null && e.response?.data != null) {
        message = e.response?.data['message'] ?? message;
      }
      Get.snackbar('Error', message, backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isSaving.value = false;
    }
  }
}
