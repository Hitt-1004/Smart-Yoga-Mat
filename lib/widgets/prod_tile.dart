import 'package:flutter/material.dart';
import 'package:smart_yoga_mat_app/models/prod.dart';

class ProductTile extends StatelessWidget {
  final Product product;
  const ProductTile({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(product.title),
      subtitle: Text(product.description),
      leading: Image.network(product.imageUrl),
      onTap: () {
        // Navigate to product details if needed
      },
    );
  }
}
