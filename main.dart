import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/book_controller.dart';
import 'pages/home_page.dart';

void main() {
  Get.put(BookController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
