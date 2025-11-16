import 'package:get/get.dart';
import '../models/book.dart';

class BookController extends GetxController {
  RxList<Book> books = <Book>[].obs;

  @override
  void onInit() {
    super.onInit();
    books.addAll([
      Book(
        title: "Petualangan Ajaib",
        author: "Zukhruf",
        description: "Ikuti petualangan penuh misteri dan kejutan yang tak terlupakan!",
        image: "assets/images/book_a.jpg",
      ),
      Book(
        title: "Rahasia Alam Semesta",
        author: "Rafi",
        description: "Temukan rahasia tersembunyi di balik alam semesta yang luas ini.",
        image: "assets/images/book_b.jpg",
      ),
      Book(
        title: "Inspirasi Sehari-hari",
        author: "Yaaquutah",
        description: "Kumpulan kisah inspiratif yang bisa memotivasi hari-harimu.",
        image: "assets/images/book_c.jpg",
      ),
    ]);
  }
}