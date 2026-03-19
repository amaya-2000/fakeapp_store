import 'package:flutter/material.dart';
import '../models/product_model.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.network(product.image, height: 200),
              SizedBox(height: 10),
              Text(product.title, style: TextStyle(fontSize: 20)),
              Text("Category: ${product.category}"),
              Text("\$${product.price}",
                  style: TextStyle(fontSize: 18, color: Colors.green)),
              SizedBox(height: 10),
              Text(product.description),
              SizedBox(height: 10),
              Text("Rating: ${product.rating} ⭐"),
            ],
          ),
        ),
      ),
    );
  }
}
