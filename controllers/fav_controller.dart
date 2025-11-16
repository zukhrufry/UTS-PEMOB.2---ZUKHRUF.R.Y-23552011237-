import 'package:get/get.dart';
import '../models/book.dart';

class FavController extends GetxController {
  RxList<Book> favBooks = <Book>[].obs;

  void toggleFavorite(Book book) {
    if (favBooks.contains(book)) {
      favBooks.remove(book);
    } else {
      favBooks.add(book);
    }
  }
}