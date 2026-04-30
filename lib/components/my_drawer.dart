import 'package:flutter/material.dart';

// Components
import '/components/my_list_tile.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: Column(
                children: [
                  // Drawer Header: Logo
                  DrawerHeader(
                    padding: EdgeInsetsGeometry.zero,
                    margin: EdgeInsetsGeometry.zero,
                    child: Icon(
                      Icons.shopping_bag,
                      size: 72,
                      color: Theme.of(context).colorScheme.inverseSurface,
                    ),
                  ),

                  // Shop Tile
                  MyListTile(
                    text: 'Shop',
                    icon: Icons.house,
                    onTap: () => Navigator.pop(context),
                  ),
                  // Cart Tile
                  MyListTile(
                    text: 'Cart',
                    icon: Icons.shopping_cart_outlined,
                    onTap: () {
                      // Handle Shop Tile tap
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/cart');
                    },
                  ),
                ],
              ),
            ),
            // Exit Shop Tile
            MyListTile(
              text: 'Exit ',
              icon: Icons.logout,
              onTap: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/intro',
                  (route) => false,
                );
                // Handle Logout Tile tap
              },
            ),
          ],
        ),
      ),
    );
  }
}
