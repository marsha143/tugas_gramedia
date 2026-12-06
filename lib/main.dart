import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/routes/app_pages.dart';

void main() {
  runApp(const GramediaApp());
}

class GramediaApp extends StatelessWidget {
  const GramediaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gramedia',
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    );
  }
}