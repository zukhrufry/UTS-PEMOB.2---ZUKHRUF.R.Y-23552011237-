import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/book.dart';
import '../controllers/fav_controller.dart';
import 'package:flutter/services.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class DetailPage extends StatelessWidget {
  final Book book;
  final FavController favController = Get.find<FavController>();

  DetailPage({required this.book});

  // Contoh method untuk download PDF dari assets
  Future<void> downloadPDF(String assetPath, String fileName) async {
    try {
      final byteData = await rootBundle.load(assetPath);
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/$fileName');
      await file.writeAsBytes(byteData.buffer.asUint8List());
      OpenFile.open(file.path); // langsung buka file
    } catch (e) {
      Get.snackbar('Error', 'Gagal membuka file PDF');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 300,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(book.image ?? 'assets/images/default.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(book.title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('oleh ${book.author}', style: TextStyle(fontSize: 16, color: Colors.grey[700])),
                  SizedBox(height: 16),
                  Text(book.description, style: TextStyle(fontSize: 14, color: Colors.grey[800])),
                  SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Obx(() => ElevatedButton.icon(
                            icon: Icon(Icons.favorite),
                            label: Text(favController.favBooks.contains(book)
                                ? 'Sudah Disukai'
                                : 'Sukai Buku'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: favController.favBooks.contains(book)
                                  ? Colors.red
                                  : Colors.grey,
                              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            onPressed: () {
                              favController.toggleFavorite(book);
                            },
                          )),
                      SizedBox(width: 16),
                      ElevatedButton.icon(
                        icon: Icon(Icons.download),
                        label: Text('Download PDF'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        onPressed: () {
                          // contoh path pdf: assets/pdf/book_a.pdf
                          downloadPDF('assets/pdf/${book.title.replaceAll(" ", "_")}.pdf',
                              '${book.title}.pdf');
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Nikmati pengalaman membaca buku ini dan temukan inspirasi baru setiap halamannya!',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600], fontStyle: FontStyle.italic),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}