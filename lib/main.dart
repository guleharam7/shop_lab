import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'cart_model.dart';
void main() => runApp(
  ChangeNotifierProvider(
    create: (_) => CartModel(),
    child: const MyApp(),
  ),
);
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) =>
    const MaterialApp(home: ProductsScreen());
}

const products = [
  Product('Book', 30, 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=200',),
  Product('Headphones',80,'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=200',),
  Product('Pen',5,'https://images.unsplash.com/photo-1583485088034-697b5bc54ccd?w=200',),
  Product('Bag',45,'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=200',),
];

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.watch<CartModel>().count;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F2FF),
      appBar: AppBar(
        title: const Text(
          'My Shop',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFAAA0E8),
        foregroundColor: Colors.white,
        actions: [
          TextButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const CartScreen(),
              ),
            ),
            child: Text(
              'Cart ($count)',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 10),
        children: [
          for (final p in products)
            Card(
              color: Colors.white,
              elevation: 3,
              margin: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(10),
                leading: Image.network(
                  p.image,
                  width: 55,
                  height: 55,
                  fit: BoxFit.cover,
                ),
                title: Text(
                  p.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF39304F),
                  ),
                ),
                subtitle: Text(
                  '\$${p.price}',
                  style: const TextStyle(
                    color: Color(0xFF8175B5),
                  ),
                ),
                trailing: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFAAA0E8),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () =>
                      context.read<CartModel>().add(p),
                  child: const Text('Add'),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartModel>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F2FF),
      appBar: AppBar(
        title: const Text(
          'My Cart',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFAAA0E8),
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 10),
              children: [
                for (final p in cart.items)
                  Card(
                    color: Colors.white,
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(10),
                      leading: Image.network(
                        p.image,
                        width: 55,
                        height: 55,
                        fit: BoxFit.cover,
                      ),
                      title: Text(
                        p.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF39304F),
                        ),
                      ),
                      subtitle: Text(
                        '\$${p.price}',
                        style: const TextStyle(
                          color: Color(0xFF8175B5),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Total: \$${cart.total.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF65569F),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
