import 'package:flutter/material.dart';
import 'package:productlist/provider/product_provider.dart';
import 'package:productlist/screens/product_details_screen.dart' show ProductDetailsScreen;
import 'package:provider/provider.dart';


class ProductListScreen extends StatefulWidget {
  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<ProductProvider>(context, listen: false)
        .getProducts();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Products'),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(50),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              onChanged: provider.search,
              decoration: InputDecoration(
                hintText: 'Search product',
                filled: true,
              ),
            ),
          ),
        ),
      ),
      body: provider.isLoadingProducts
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: provider.products.length,
              itemBuilder: (context, index) {
                final product = provider.products[index];
                return ListTile(
                  leading: Image.network(product.thumbnail),
                  title: Text(product.title),
                  subtitle: Text('₹ ${product.price}'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ProductDetailsScreen(id: product.id),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
