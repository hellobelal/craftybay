import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/cart_provider.dart';
import '../../widgets/primary_button.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Cart'), automaticallyImplyLeading: false),
      body: cart.items.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: cart.items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (_, i) {
                final it = cart.items[i];
                return Card(
                  elevation: 1,
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Row(children: [
                      Container(
                        width: 70, height: 70, color: AppColors.light,
                        child: Image.network(it.product.thumbnail, fit: BoxFit.contain),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(it.product.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
                          Text('Color: ${it.color}  Size: ${it.size}', style: const TextStyle(fontSize: 12, color: AppColors.grey)),
                          Text('\$${(it.product.finalPrice * it.qty).toStringAsFixed(2)}',
                              style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                        ]),
                      ),
                      Column(children: [
                        InkWell(onTap: () => cart.remove(it), child: const Icon(Icons.delete_outline, color: AppColors.grey)),
                        Row(children: [
                          InkWell(onTap: () => cart.changeQty(it, -1), child: const Icon(Icons.remove_circle_outline, size: 22)),
                          Padding(padding: const EdgeInsets.symmetric(horizontal: 6), child: Text('${it.qty}')),
                          InkWell(onTap: () => cart.changeQty(it, 1), child: const Icon(Icons.add_circle, size: 22, color: AppColors.primary)),
                        ]),
                      ]),
                    ]),
                  ),
                );
              },
            ),
      bottomNavigationBar: cart.items.isEmpty
          ? null
          : Container(
              padding: const EdgeInsets.all(16),
              color: AppColors.primary.withOpacity(.08),
              child: SafeArea(
                child: Row(children: [
                  Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('Total Price', style: TextStyle(color: AppColors.grey, fontSize: 12)),
                    Text('\$${cart.total.toStringAsFixed(2)}',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary)),
                  ]),
                  const SizedBox(width: 24),
                  Expanded(
                    child: PrimaryButton(
                      text: 'Checkout',
                      onTap: () {
                        cart.clear();
                        showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                                title: const Text('Order placed'),
                                content: const Text('Thank you for shopping with CraftyBay!'),
                                actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))]));
                      },
                    ),
                  ),
                ]),
              ),
            ),
    );
  }
}
