import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../Product Detail Screen/product_detail_screen.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      child: ListTile(
        leading: Image.network(product.image, width: 50),
        title: Text(product.title, maxLines: 1),
        subtitle: Text("\$${product.price}"),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProductDetailScreen(product: product),
            ),
          );
        },
      ),
    );
  }
}
