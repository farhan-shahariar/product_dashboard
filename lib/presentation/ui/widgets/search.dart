import 'package:flutter/material.dart';

import '../../state_holders/product_controller.dart';

class Search extends StatelessWidget {
  const Search({super.key, required this.productController});

  final ProductController productController;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: (value) {
        productController.searchProducts(value);
      },
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.search),
        hintText: 'Search',
        suffixIcon: Padding(
          padding: const EdgeInsets.only(right: 8),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              items: [
                DropdownMenuItem(value: 'All', child: Text('All')),
                DropdownMenuItem(
                  value: 'electronics',
                  child: Text('Electronics'),
                ),
                DropdownMenuItem(value: 'jewelery', child: Text('Jewelery')),
                DropdownMenuItem(
                  value: 'men\'s clothing',
                  child: Text('Men\'s Clothing'),
                ),
                DropdownMenuItem(
                  value: 'women\'s clothing',
                  child: Text('Women\'s Clothing'),
                ),
              ],
              onChanged: (String? value) {
                if (value != null) {
                  productController.filterByCategory(value);
                }
              },
              icon: Icon(Icons.filter_list, size: 30, color: Colors.black54),
            ),
          ),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(24),
        ),
        filled: true,
        fillColor: Colors.grey[200],
      ),
    );
  }
}
