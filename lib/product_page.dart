import 'package:flutter/material.dart';
import 'package:mi_proyecto_1/custom_bottom_nav.dart';
import 'package:mi_proyecto_1/product_model.dart';
import 'package:mi_proyecto_1/product_service.dart';
import 'package:mi_proyecto_1/user/application/providers/user_username_provider.dart';
import 'package:provider/provider.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final ProductService productService = ProductService();
  late Future<List<Product>> products;

  @override
  void initState() {
    super.initState();
    products = productService.fecthProducts();
  }

  @override
  Widget build(BuildContext context) {
    final String userName =
        Provider.of<UserUsernameProvider>(context).username ?? 'Guest';

    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: EdgeInsets.all(8.0),
          child: Text(
            "Hi, $userName",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
        automaticallyImplyLeading: false,
      ),

      body: FutureBuilder<List<Product>>(
        future: products,
        builder: (BuildContext context, AsyncSnapshot<List<Product>> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No products available"));
          }

          final productList = snapshot.data!;

          return Padding(
            padding: EdgeInsets.all(12.0),

            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 columns
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),

              itemCount: productList.length,

              itemBuilder: (context, index) {
                final product = productList[index];

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(product.image, fit: BoxFit.cover),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      "\$${product.price}",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue[800],
                      ),
                    ),
                  ],
                );
              },
            ),
          );
        },
      ),

      bottomNavigationBar: CustomBottomNav(currentIndex: 0),
    );
  }
}
