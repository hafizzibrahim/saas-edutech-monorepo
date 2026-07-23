import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/playlist_builder_controller.dart';
import '../../../../core/theme/app_theme.dart';

class PlaylistBuilderView extends StatelessWidget {
  const PlaylistBuilderView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PlaylistBuilderController());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Top Header
        Padding(
          padding: const EdgeInsets.fromLTRB(40, 40, 40, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Susun Jadwal / Playlist',
                style: GoogleFonts.fredoka(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  OutlinedButton(
                    onPressed: () {},
                    child: const Text('Batal'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.grey.shade700,
                      side: BorderSide(color: Colors.grey.shade300),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Obx(() => ElevatedButton(
                    onPressed: (controller.isSaving.value || controller.selectedMaterialIds.isEmpty) 
                      ? null 
                      : controller.savePlaylist,
                    child: controller.isSaving.value 
                      ? const SizedBox(height: 16, width: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                      : const Text('Simpan Playlist'),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    ),
                  )),
                ],
              )
            ],
          ),
        ),
        
        // Custom Title Input (like the screenshot header)
        Padding(
          padding: const EdgeInsets.fromLTRB(40, 24, 40, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: controller.titleController,
                style: GoogleFonts.fredoka(fontSize: 32, fontWeight: FontWeight.bold),
                decoration: InputDecoration(
                  hintText: 'Matematika Dasar Semester 1',
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  filled: false,
                  hintStyle: GoogleFonts.fredoka(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.grey.shade400),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Tarik materi dari katalog ke daftar playlist Anda.',
                style: TextStyle(color: Colors.grey.shade600),
              )
            ],
          ),
        ),
        
        // Two Column Layout
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Panel Kiri: Katalog
              Expanded(
                flex: 4,
                child: Container(
                  margin: const EdgeInsets.only(left: 40, bottom: 40),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('KATALOG MATERI', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1)),
                            Icon(Icons.filter_list, size: 16, color: Colors.grey.shade500),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Cari video, kuis, dokumen...',
                            prefixIcon: const Icon(Icons.search),
                            filled: true,
                            fillColor: AppTheme.background,
                            contentPadding: const EdgeInsets.symmetric(vertical: 0),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade200)),
                            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade200)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Row(
                          children: [
                            _buildFilterChip('Semua', true),
                            _buildFilterChip('Video', false),
                            _buildFilterChip('Dokumen', false),
                            _buildFilterChip('Kuis', false),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Divider(height: 1),
                      Expanded(
                        child: Obx(() {
                          if (controller.isLoadingMaterials.value) {
                            return const Center(child: CircularProgressIndicator());
                          }
                          return ListView.separated(
                            padding: const EdgeInsets.all(24),
                            itemCount: controller.materials.length,
                            separatorBuilder: (context, index) => const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final material = controller.materials[index];
                              bool isVideo = material['type'] == 'game' || material['type'] == 'video';
                              Color iconColor = isVideo ? AppTheme.primary : AppTheme.error;
                              IconData icon = isVideo ? Icons.play_circle_fill : Icons.picture_as_pdf;
                              
                              return InkWell(
                                onTap: () => controller.toggleSelection(material['id']),
                                borderRadius: BorderRadius.circular(8),
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey.shade200),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        backgroundColor: iconColor.withAlpha(25),
                                        child: Icon(icon, color: iconColor, size: 20),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(material['title'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                            const SizedBox(height: 4),
                                            Text('${isVideo ? 'Video' : 'PDF'} • 5 Menit', style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
                                          ],
                                        ),
                                      ),
                                      Icon(Icons.drag_indicator, color: Colors.grey.shade400),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        }),
                      )
                    ],
                  ),
                ),
              ),
              
              const SizedBox(width: 24),
              
              // Panel Kanan: Playlist Items
              Expanded(
                flex: 6,
                child: Container(
                  margin: const EdgeInsets.only(right: 40, bottom: 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('ISI PLAYLIST SAAT INI', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1)),
                              Obx(() => Text('${controller.selectedMaterialIds.length} Item • Estimasi 15 Menit', style: TextStyle(color: Colors.grey.shade500, fontSize: 11))),
                            ],
                          ),
                          Icon(Icons.delete_outline, size: 20, color: Colors.grey.shade600),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Expanded(
                        child: Obx(() {
                          final selectedItems = controller.materials.where((m) => controller.selectedMaterialIds.contains(m['id'])).toList();
                          
                          if (selectedItems.isEmpty) {
                            return Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: Colors.grey.shade200, style: BorderStyle.solid),
                              ),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.add_circle_outline, size: 40, color: Colors.grey.shade400),
                                    const SizedBox(height: 12),
                                    Text('Tarik item ke sini', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade600)),
                                    const SizedBox(height: 4),
                                    Text('atau klik untuk menelusuri katalog', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                                  ],
                                ),
                              ),
                            );
                          }
                          
                          return ListView.separated(
                            itemCount: selectedItems.length + 1, // +1 for the drop zone
                            separatorBuilder: (context, index) => const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              if (index == selectedItems.length) {
                                return Container(
                                  padding: const EdgeInsets.all(24),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.add_circle_outline, size: 20, color: Colors.grey.shade500),
                                      const SizedBox(width: 8),
                                      Text('Tarik item ke sini', style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
                                    ],
                                  ),
                                );
                              }
                              
                              final item = selectedItems[index];
                              bool isVideo = item['type'] == 'game' || item['type'] == 'video';
                              Color iconColor = isVideo ? AppTheme.primary : AppTheme.error;
                              IconData icon = isVideo ? Icons.play_circle_fill : Icons.picture_as_pdf;
                              
                              return Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: index == 0 ? AppTheme.primary : Colors.grey.shade200, width: index == 0 ? 2 : 1),
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withAlpha(5),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    )
                                  ]
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        color: AppTheme.primary,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Center(
                                        child: Text('${index + 1}', style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Icon(icon, color: iconColor),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(item['title'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                                          const SizedBox(height: 4),
                                          Text('${isVideo ? 'Video' : 'PDF'} • 3 Menit', style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
                                        ],
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.close, size: 18),
                                      color: Colors.grey.shade400,
                                      onPressed: () => controller.toggleSelection(item['id']),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        }),
                      )
                    ],
                  ),
                ),
              ),
            ],
          )
        ),
      ],
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primary.withAlpha(25) : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? AppTheme.primary : Colors.grey.shade600,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          fontSize: 12,
        ),
      ),
    );
  }
}
