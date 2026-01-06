import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  // PHẢI CÓ HÀM NÀY ĐỂ HẾT LỖI ẢNH 43
  void _showPaymentSuccess(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Icon(Icons.check_circle, color: Colors.green, size: 60),
        content: const Text("Thanh toán thành công!\nCảm ơn bạn đã ủng hộ Lion Shop.", textAlign: TextAlign.center),
        actions: [
          TextButton(
            onPressed: () {
              Provider.of<CartProvider>(context, listen: false).clearCart();
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/home');
            },
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("Giỏ hàng")),
      body: cart.items.isEmpty 
        ? const Center(child: Text("Trống trơn!")) 
        : ListView.builder(
            itemCount: cart.items.length,
            itemBuilder: (context, i) {
              var item = cart.items.values.toList()[i];
              var productId = cart.items.keys.toList()[i];
              return ListTile(
                title: Text(item.name),
                subtitle: Text("\$${item.price} x ${item.quantity}"),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => cart.removeItem(productId), 
                ),
              );
            },
          ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
          onPressed: cart.items.isEmpty ? null : () => _showPaymentSuccess(context),
          child: const Text("THANH TOÁN NGAY", style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}