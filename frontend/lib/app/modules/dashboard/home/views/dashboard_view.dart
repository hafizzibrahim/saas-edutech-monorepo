import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/dashboard_controller.dart';
import '../../materials/views/materials_view.dart';
import '../../playlist_builder/views/playlist_builder_view.dart';
import '../../../../core/theme/app_theme.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  Widget _buildSidebarItem(String title, IconData icon, int index) {
    return Obx(() {
      final isSelected = controller.selectedIndex.value == index;
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: ListTile(
          leading: Icon(
            icon, 
            color: isSelected ? AppTheme.primary : Colors.grey.shade600,
          ),
          title: Text(
            title, 
            style: TextStyle(
              color: isSelected ? AppTheme.primary : Colors.grey.shade800,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          selected: isSelected,
          selectedTileColor: AppTheme.primary.withAlpha(25),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          onTap: () => controller.changeTab(index),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar Panel
          Container(
            width: 260,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(right: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Column(
              children: [
                // Logo Area
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Row(
                    children: [
                      const Icon(Icons.school, color: AppTheme.primary, size: 28),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'EduFlow SaaS',
                            style: GoogleFonts.fredoka(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primary,
                            ),
                          ),
                          Text(
                            'Central High District',
                            style: TextStyle(fontSize: 10, color: Colors.grey.shade500),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                
                // Menu Items
                _buildSidebarItem('Dashboard', Icons.dashboard_outlined, 0),
                _buildSidebarItem('Library', Icons.inventory_2_outlined, 1),
                _buildSidebarItem('Playlists', Icons.playlist_play, 2),
                _buildSidebarItem('Settings', Icons.settings_outlined, 3),
                
                const Spacer(),
                
                // Footer Menu
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 45),
                          foregroundColor: AppTheme.textHeading,
                          side: BorderSide(color: AppTheme.textHeading.withAlpha(50)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Upgrade Plan'),
                      ),
                      const SizedBox(height: 12),
                      ListTile(
                        leading: const Icon(Icons.logout, size: 20),
                        title: const Text('Logout', style: TextStyle(fontSize: 14)),
                        contentPadding: EdgeInsets.zero,
                        onTap: controller.logout,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          
          // Main Content Area
          Expanded(
            child: Column(
              children: [
                // Top Header (Optional for user profile)
                Container(
                  height: 70,
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(icon: const Icon(Icons.star_border), onPressed: () {}),
                      IconButton(icon: const Icon(Icons.thumb_up_alt_outlined), onPressed: () {}),
                      IconButton(icon: const Icon(Icons.thumb_down_alt_outlined), onPressed: () {}),
                      const SizedBox(width: 16),
                      const CircleAvatar(
                        radius: 16,
                        backgroundColor: AppTheme.accent,
                        child: Icon(Icons.person, color: Colors.white, size: 20),
                      )
                    ],
                  ),
                ),
                // Content Body
                Expanded(
                  child: Container(
                    color: AppTheme.background,
                    child: Obx(() {
                      if (controller.selectedIndex.value == 1) {
                        return const MaterialsView();
                      } else if (controller.selectedIndex.value == 2) {
                        return const PlaylistBuilderView();
                      } else if (controller.selectedIndex.value == 3) {
                        return const Center(child: Text('Settings View'));
                      }
                      return _buildDashboardHome();
                    }),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDashboardHome() {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Buat PIN Kelas',
            style: GoogleFonts.fredoka(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Hasilkan PIN sementara untuk akses siswa ke sesi kelas saat ini.',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
          ),
          const SizedBox(height: 32),
          
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Main PIN Card
              Expanded(
                flex: 7,
                child: Card(
                  elevation: 0,
                  color: Colors.white,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 60),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white,
                          AppTheme.primary.withAlpha(20),
                        ],
                      ),
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade800,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Stitch - Design with AI', // Placeholder text matching the image
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Obx(() => Text(
                          controller.currentPin.value.isEmpty ? '123-456' : controller.currentPin.value,
                          style: GoogleFonts.fredoka(
                            fontSize: 72, 
                            fontWeight: FontWeight.bold, 
                            color: AppTheme.primary,
                            letterSpacing: 4
                          ),
                        )),
                        const SizedBox(height: 40),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            OutlinedButton.icon(
                              onPressed: controller.isLoading.value ? null : controller.generatePin,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Segarkan PIN'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppTheme.textHeading,
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                            ),
                            const SizedBox(width: 16),
                            ElevatedButton.icon(
                              onPressed: () {}, // Salin PIN
                              icon: const Icon(Icons.copy),
                              label: const Text('Salin PIN'),
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 24),
              // Side Stats Cards
              Expanded(
                flex: 3,
                child: Column(
                  children: [
                    _buildStatCard(Icons.people_alt_outlined, 'Siswa Aktif', '32', '/ 40'),
                    const SizedBox(height: 16),
                    _buildStatCard(Icons.schedule, 'Sesi Dimulai', '08:00 AM', '\nSenin, 24 Okt 2023'),
                    const SizedBox(height: 16),
                    Card(
                      elevation: 0,
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.info_outline, size: 20),
                                const SizedBox(width: 8),
                                Text('Cara Penggunaan', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade800)),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Bagikan PIN ini kepada siswa. Mereka dapat memasukkan PIN di perangkat mereka untuk bergabung secara otomatis ke kelas Anda.',
                              style: TextStyle(fontSize: 12, color: Colors.grey.shade600, height: 1.5),
                            ),
                            const SizedBox(height: 12),
                            const Text('Lihat panduan lengkap →', style: TextStyle(fontSize: 12, color: AppTheme.primary, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildStatCard(IconData icon, String title, String mainValue, String subValue) {
    return Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: AppTheme.primary.withAlpha(20),
              child: Icon(icon, color: AppTheme.primary),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                  const SizedBox(height: 4),
                  RichText(
                    text: TextSpan(
                      style: GoogleFonts.quicksand(color: AppTheme.textHeading),
                      children: [
                        TextSpan(text: mainValue, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                        TextSpan(text: subValue, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                      ]
                    )
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
