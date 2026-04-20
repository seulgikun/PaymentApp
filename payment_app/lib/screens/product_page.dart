import 'package:flutter/material.dart';
import 'package:payment_app/screens/checkout_page.dart';


class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  _ProductPageState createState() => _ProductPageState();

}

class _ProductPageState  extends State{
  int _quantity = 1;
  final double _price = 50.99;
  @override
  Widget build(BuildContext context){
    final total = _price * _quantity;
    return Scaffold(
      appBar: AppBar(title: const Text('shop')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                  'https://plus.unsplash.com/premium_photo-1679513691474-73102089c117?q=80&w=1113&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                height: 220,
                fit: BoxFit.cover,
                errorBuilder: (_,_,_) => Container(
                  height: 220,
                  color: Colors.grey[800],
                  child: const Icon(
                    Icons.headphones,
                    size: 80, color:
                  Colors.white54,
                  ),
                )
              ),
            ),

            const SizedBox(height: 50),
            const Text('Wireless Headphones', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),

            const SizedBox(height: 8),
            Text('₱${_price.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 20, color: Colors.greenAccent)),
              const SizedBox(height: 12),
              Text('Premium noise-cancelling wirelss headphone with 1000-hours battery life hehe.',
              style: TextStyle(fontSize: 14, color: Colors.grey[400]),
              ),
            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton.filled(
                  onPressed: _quantity > 1 ? () => setState(() => _quantity--) : null,
                  icon: const Icon(Icons.remove),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.grey[800],
                    disabledForegroundColor: Colors.grey[900],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    '$_quantity',
                    style: const TextStyle(
                        fontSize: 24,
                      fontWeight: FontWeight.bold),
                  ),
                ),

                IconButton(
                  onPressed: () => setState(() => _quantity++),
                  icon: const Icon(Icons.add),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                  ),

                )

              ],
            ),

            const SizedBox(height: 30),

            Center(
              child: Text(
                'Total: ₱${total.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 16, color: Colors.white70),
              ),
            ),

              const Spacer(),

              ElevatedButton.icon(
                  onPressed: () => Navigator.push(
                    context, MaterialPageRoute(
                      builder: (_) => CheckoutPage(
                        productName: 'Wireless Headphones',
                        price: _price,
                        quantity: _quantity,
                      ),
                      ),
                      ),
                      icon: const Icon(Icons.shopping_cart),
                      label:Text('Buy Now - ₱${total.toStringAsFixed(2)})',
                        style: const TextStyle(fontSize: 16)),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        shape:  RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
              )

          ],
        ),
      ),
    );
  }



}