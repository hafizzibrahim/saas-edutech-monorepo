import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/materials_controller.dart';
import '../../../../core/theme/app_theme.dart';

class MaterialsView extends StatelessWidget {
  const MaterialsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MaterialsController());

    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Area
          Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: controller.search,
                  decoration: InputDecoration(
                    hintText: 'Cari materi, topik, atau mata pelajaran...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add),
                label: const Text('Create New'),
              )
            ],
          ),
          const SizedBox(height: 32),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Katalog Materi',
                    style: GoogleFonts.fredoka(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Jelajahi dan kelola sumber daya pembelajaran untuk kelas Anda.',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ],
              ),
              Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: () {}, 
                    icon: const Icon(Icons.filter_list, size: 18), 
                    label: const Text('Filter'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.primary,
                      side: const BorderSide(color: AppTheme.primary),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Row(
                      children: [
                        Text('Semua Tipe', style: TextStyle(color: Colors.grey.shade700)),
                        const Icon(Icons.keyboard_arrow_down, size: 18),
                      ],
                    ),
                  ),
                ],
              )
            ],
          ),
          const SizedBox(height: 24),
          
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value && controller.materials.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              // Add a mock "Tambah Materi" card at the end
              int itemCount = controller.materials.length + 1;

              return GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.8,
                ),
                itemCount: itemCount,
                itemBuilder: (context, index) {
                  if (index == controller.materials.length) {
                    return _buildAddCard();
                  }

                  final material = controller.materials[index];
                  return _buildMaterialCard(material);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildMaterialCard(dynamic material) {
    bool isVideo = material['type'] == 'game' || material['type'] == 'video'; // Adjust logic based on real data
    Color badgeColor = isVideo ? AppTheme.primary : AppTheme.success;
    IconData badgeIcon = isVideo ? Icons.play_circle_fill : Icons.picture_as_pdf;
    String badgeText = isVideo ? 'Video' : 'PDF';

    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 5,
            child: Container(
              color: AppTheme.background,
              child: Stack(
                children: [
                  Center(
                    child: Icon(
                      isVideo ? Icons.play_circle_outline : Icons.insert_drive_file_outlined, 
                      size: 64, 
                      color: badgeColor.withAlpha(100)
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: badgeColor.withAlpha(50)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(badgeIcon, size: 12, color: badgeColor),
                          const SizedBox(width: 4),
                          Text(
                            badgeText, 
                            style: TextStyle(color: badgeColor, fontSize: 10, fontWeight: FontWeight.bold)
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    material['title'] ?? '',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    material['description'] ?? 'Konsep dasar yang disajikan dengan menarik untuk pemahaman siswa.',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12, height: 1.4),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Kelas ${material['grade_level']}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.primary)),
                      Row(
                        children: [
                          Icon(Icons.schedule, size: 14, color: Colors.grey.shade500),
                          const SizedBox(width: 4),
                          Text('45 Min', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                        ],
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddCard() {
    return Card(
      elevation: 0,
      color: AppTheme.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade300, style: BorderStyle.solid),
      ),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, size: 48, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            const Text('Tambah Materi', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text('Unggah video, dokumen,\natau buat kuis baru.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
          ],
        ),
      ),
    );
  }
}
