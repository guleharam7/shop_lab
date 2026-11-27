import 'package:flutter/foundation.dart';
class Product {
  final String name;
  final double price;
  final String image;
  const Product(this.name, this.price, this.image);
}
class CartModel extends ChangeNotifier {
  final List<Product> _items = [];
  List<Product> get items => List.unmodifiable(_items);
  int get count => _items.length;
  double get total {
    final sum = _items.fold(0.0, (s,p) => s+p.price);
    return sum > 100 ? sum * 0.9 : sum;
  }
  void add(Product p) {
    _items.add(p);
    notifyListeners();
  }
  void remove(Product p) {
    _items.remove(p);
    notifyListeners();
  }
}