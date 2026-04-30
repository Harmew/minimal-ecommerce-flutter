import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecommerce/components/my_button.dart';
import 'package:ecommerce/models/product.dart';

// Models
import '/models/shop.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  // Remove from cart button pressed
  void removeFromCart(BuildContext context, Product product) {
    // Show a dialog box to ask user to confirm removal
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: const Text("Remove this item from cart?"),
        actions: [
          // Cancel button
          MaterialButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),

          // Confirm button
          MaterialButton(
            onPressed: () {
              // Add product to cart
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Item removed from cart!")),
              );

              // Close the dialog box
              Navigator.pop(context);

              // Remove product from cart
              context.read<Shop>().removeFromCart(product);
            },
            child: const Text("Confirm"),
          ),
        ],
      ),
    );
  }

  // User pressed pay button
  void payButtonPressed(BuildContext context) {
    // Show a dialog box to ask user to confirm payment
    showDialog(
      context: context,
      builder: (context) => const AlertDialog(
        content: Text("User wants to pay! Implement payment logic here..."),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Get the cart list from the Shop provider
    final cart = context.watch<Shop>().cart;

    //

    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart')),
      body: SafeArea(
        child: Column(
          children: [
            // Cart list
            Expanded(
              child: cart.isEmpty
                  ? Center(
                      child: Text(
                        "Your cart is empty",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.inverseSurface,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: cart.length,
                      itemBuilder: (context, index) {
                        final product = cart[index];
                        return ListTile(
                          title: Text(product.name),
                          subtitle: Text(
                            '\$${product.price.toStringAsFixed(2)}',
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () => removeFromCart(context, product),
                          ),
                        );
                      },
                    ),
            ),

            // Pay button
            cart.isEmpty
                ? const SizedBox()
                : MyButton(
                    onTap: () => payButtonPressed(context),
                    child: const Text("PAY NOW"),
                  ),
          ],
        ),
      ),
    );
  }
}
