import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/web_login_controller.dart';
import '../../../../core/theme/app_theme.dart';

class WebLoginView extends GetView<WebLoginController> {
  const WebLoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Center(
        child: Container(
          width: 1000,
          height: 600,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(15),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              // Panel Kiri: Promosi / Grafis
              Expanded(
                flex: 5,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withAlpha(15),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      bottomLeft: Radius.circular(24),
                    ),
                  ),
                  padding: const EdgeInsets.all(40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.school, color: AppTheme.primary, size: 32),
                          const SizedBox(width: 12),
                          Text(
                            'EduFlow SaaS',
                            style: GoogleFonts.fredoka(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primary,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      // Placeholder Ilustrasi
                      Center(
                        child: Icon(
                          Icons.menu_book,
                          size: 180,
                          color: AppTheme.primary.withAlpha(100),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '"Sistem yang sangat membantu mengatur kurikulum dengan rapi."',
                              style: TextStyle(fontStyle: FontStyle.italic),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: AppTheme.primary,
                                  child: const Text('AK', style: TextStyle(color: Colors.white)),
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Bpk. Ahmad Kurniawan', style: TextStyle(fontWeight: FontWeight.bold)),
                                    Text('Kepala Sekolah, SMAN 1', style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                                  ],
                                )
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
              
              // Panel Kanan: Form Login
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Masuk ke Akun Anda',
                        style: GoogleFonts.fredoka(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Selamat datang kembali! Silakan masukkan detail Anda.',
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                      const SizedBox(height: 40),
                      
                      const Text('Alamat Email', style: TextStyle(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      TextField(
                        controller: controller.emailController,
                        decoration: const InputDecoration(
                          hintText: 'nama@sekolah.edu',
                        ),
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 24),
                      
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Kata Sandi', style: TextStyle(fontWeight: FontWeight.w600)),
                          TextButton(
                            onPressed: () {}, 
                            child: const Text('Lupa Kata Sandi?', style: TextStyle(color: AppTheme.primary))
                          ),
                        ],
                      ),
                      TextField(
                        controller: controller.passwordController,
                        decoration: const InputDecoration(
                          hintText: '••••••••',
                        ),
                        obscureText: true,
                      ),
                      const SizedBox(height: 16),
                      
                      Row(
                        children: [
                          Checkbox(
                            value: false,
                            onChanged: (val) {},
                            activeColor: AppTheme.primary,
                          ),
                          const Text('Ingat saya di perangkat ini'),
                        ],
                      ),
                      const SizedBox(height: 24),
                      
                      Obx(() => ElevatedButton(
                        onPressed: controller.isLoading.value ? null : controller.login,
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                        ),
                        child: controller.isLoading.value 
                          ? const SizedBox(
                              height: 20, 
                              width: 20, 
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)
                            )
                          : const Text('Masuk'),
                      )),
                      const SizedBox(height: 24),
                      
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Belum punya akun? ', style: TextStyle(color: Colors.grey.shade600)),
                          GestureDetector(
                            onTap: () {},
                            child: const Text('Daftar Akun Baru', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
                          )
                        ],
                      ),
                      
                      const Spacer(),
                      Center(
                        child: Text(
                          '© 2024 EduFlow SaaS. Hak Cipta Dilindungi.',
                          style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
