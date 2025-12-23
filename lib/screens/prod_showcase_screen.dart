import 'package:flutter/material.dart';
import 'package:smart_yoga_mat_app/database/db_helper.dart';
import 'package:smart_yoga_mat_app/models/prod.dart';
import 'package:smart_yoga_mat_app/widgets/prod_tile.dart';

class ProductShowcaseScreen extends StatefulWidget {
  const ProductShowcaseScreen({Key? key}) : super(key: key);

  @override
  _ProductShowcaseScreenState createState() => _ProductShowcaseScreenState();
}

class _ProductShowcaseScreenState extends State<ProductShowcaseScreen> {
  List<Product> products = [];

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    final dbHelper = DatabaseHelper.instance;
    final productData = await dbHelper.queryAllProducts();
    setState(() {
      products = productData.map((data) => Product.fromMap(data)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Showcase')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ProductTile(product: products[index]);
        },
      ),
    );
  }
}
