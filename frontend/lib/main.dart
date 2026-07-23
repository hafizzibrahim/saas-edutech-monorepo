import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

import 'app/core/theme/app_theme.dart';
import 'app/routes/app_pages.dart';
import 'app/core/network/api_client.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Load .env
  await dotenv.load(fileName: ".env");
  
  // Init API Client Singleton
  ApiClient();

  // Tentukan Route Awal berdasarkan platform
  // Jika di Web -> WEB_LOGIN, jika di Android -> KIOSK_LOGIN
  // (Untuk sementara, karena kiosk-login belum dibuat, kita fallback ke WEB_LOGIN)
  String initialRoute = kIsWeb ? AppPages.INITIAL_WEB : AppPages.INITIAL_WEB; 
  // TODO: Ubah ke AppPages.INITIAL_KIOSK untuk Android nanti

  runApp(
    GetMaterialApp(
      title: "SaaS EdTech",
      initialRoute: initialRoute,
      getPages: AppPages.routes,
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
    ),
  );
}
